import 'dart:async';
import 'dart:io';
import 'package:syncaid_client/syncaid_client.dart';

class Token implements ClientAuthKeyProvider {
  final String token;
  Token(this.token);
  @override
  Future<String?> get authHeaderValue async => 'Bearer $token';
}

Future<Client> guest() async {
  final c = Client('http://127.0.0.1:8080/');
  c.authKeyProvider = Token(await c.guest.issue());
  return c;
}

void expect(bool value, String detail) {
  if (!value) throw StateError(detail);
  print('PASS $detail');
}

Future<bool> accepted(Future<dynamic> op) async {
  try {
    await op;
    return true;
  } on AidError {
    return false;
  }
}

int i = 0;
Future<void> main() async {
  final h = await guest(),
      a = await guest(),
      b = await guest(),
      v = await guest(),
      w = await guest(),
      u = await guest(),
      lateUser = await guest();
  final code = await h.aid.createRoom(
    'Host',
    RoomSettings(
      title: 'Isolated test',
      purpose: 'Fictional data',
      venue: 'Campus',
      listed: false,
      moderated: false,
      zones: ['A', 'B'],
      categories: [
        ResourceCategory(label: 'Water', unit: 'bottles', reusable: false),
        ResourceCategory(label: 'Adapter', unit: 'piece', reusable: true),
      ],
      limit: 20,
      priority: true,
      hours: 2,
    ),
  );
  Future<Snapshot> state() => h.aid.state(code);
  Future<void> act(
    Client c,
    String k, {
    int id = 0,
    int q = 0,
    int item = 0,
    String note = '',
    String? nonce,
  }) => c.aid.act(
    code,
    Operation(
      kind: k,
      target: id,
      amount: q,
      item: item,
      zone: 'A',
      note: note,
      nonce: nonce ?? 'op-${++i}',
    ),
  );
  expect(
    !(await h.aid.directory()).any((r) => r.code == code),
    'private directory isolation',
  );
  expect(
    !await accepted(a.aid.joinRoom('BADCODE', 'A', 'Provider')),
    'invalid room',
  );
  expect(
    !await accepted(a.aid.joinRoom(code, 'A', 'Provider')),
    'private code denied',
  );
  expect(!await accepted(a.aid.state(code)), 'outsider snapshot denied');
  final p = await h.aid.invitation(code, 'Provider'),
      vol = await h.aid.invitation(code, 'Volunteer'),
      req = await h.aid.invitation(code, 'Requester');
  expect(
    !await accepted(a.aid.joinRoom(p, 'A', 'Coordinator')),
    'role escalation denied',
  );
  await a.aid.joinRoom(p, 'A', 'Provider');
  await b.aid.joinRoom(p, 'B', 'Provider');
  await v.aid.joinRoom(vol, 'V', 'Volunteer');
  await w.aid.joinRoom(vol, 'W', 'Volunteer');
  await u.aid.joinRoom(req, 'U', 'Requester');
  expect(
    !await accepted(act(u, 'request', q: 100, id: 3)),
    'waiting room protected',
  );
  await act(h, 'start');
  final stream = StreamIterator(u.aid.watch(code));
  await stream.moveNext().timeout(const Duration(seconds: 10));
  final old = stream.current.room.revision;
  final sw = Stopwatch()..start();
  await act(u, 'request', q: 100, id: 3);
  await stream.moveNext().timeout(const Duration(seconds: 10));
  expect(
    stream.current.room.revision > old,
    'stream update including request round trip ${sw.elapsedMilliseconds} ms',
  );
  await stream.cancel();
  final n = (await state()).room.needs.first.ref;
  expect(!await accepted(act(a, 'approve', id: n, q: 3)), 'host permission');
  await act(h, 'approve', id: n, q: 3);
  await act(a, 'offer', q: 60, nonce: 'retry');
  await act(a, 'offer', q: 60, nonce: 'retry');
  final first = await state();
  expect(
    first.plan.single.quantity == 60 && first.room.lots.length == 1,
    'partial proposal and retry',
  );
  await act(b, 'offer', q: 40);
  expect(
    !await accepted(act(h, 'reserve', id: first.room.revision)),
    'stale proposal',
  );
  final full = await state();
  expect(full.plan.length == 2, 'two suppliers');
  final wins = await Future.wait([
    for (int j = 0; j < 2; j++)
      accepted(act(h, 'reserve', id: full.room.revision)),
  ]);
  expect(wins.where((v) => v).length == 1, 'concurrent reservations');
  final tasks = (await state()).room.tasks;
  expect(
    tasks.length == 2 && tasks.every((t) => t.receipt == null),
    'reserved is not delivered',
  );
  for (final c in [v, w]) {
    await act(c, 'availability', id: 1, q: 100);
  }
  for (final t in tasks) {
    final race = await Future.wait([
      for (final c in [v, w]) accepted(act(c, 'claim', id: t.ref)),
    ]);
    expect(race[0] != race[1], 'exclusive claim ${t.ref}');
    expect(!await accepted(act(u, 'confirm', id: t.ref)), 'no early receipt');
    await act(race[0] ? v : w, 'pickup', id: t.ref);
    expect(!await accepted(act(a, 'confirm', id: t.ref)), 'only recipient');
    await act(u, 'confirm', id: t.ref);
    await act(u, 'confirm', id: t.ref);
  }
  await lateUser.aid.joinRoom(p, 'Late', 'Provider');
  final end = await lateUser.aid.state(code);
  expect(
    end.room.tasks
            .where((t) => t.receipt != null)
            .fold<int>(0, (q, t) => q + t.allocation.quantity) ==
        100,
    'late join and no duplicate credit',
  );
  await act(u, 'request', q: 1, id: 2, item: 1);
  await act(h, 'approve', id: (await state()).room.needs.last.ref, q: 2);
  await act(a, 'offer', q: 1, item: 1);
  await act(h, 'reserve', id: (await state()).room.revision);
  await act(v, 'claim', id: 3);
  await act(v, 'pickup', id: 3);
  await act(u, 'report', id: 3, note: 'Verify packaging');
  expect(
    !await accepted(act(u, 'confirm', id: 3)),
    'open dispute freezes handoff',
  );
  await act(
    h,
    'resolve',
    id: (await state()).room.disputes.single.ref,
    note: 'Checked',
  );
  await act(u, 'confirm', id: 3);
  await act(u, 'return', id: 3);
  expect((await state()).room.lots.last.free == 0, 'pending return');
  await act(a, 'verify', id: 3);
  expect((await state()).room.lots.last.free == 1, 'verified return');
  await act(h, 'end');
  expect(!await accepted(act(a, 'offer', q: 10)), 'closed room immutable');
  final resumed = await u.aid
      .watch(code)
      .first
      .timeout(const Duration(seconds: 10));
  expect(
    resumed.room.phase == 'Ended' && resumed.room.tasks.length == 3,
    'stream reconnect to closed summary',
  );
  final settings = (await state()).room.settings;
  settings.listed = true;
  settings.moderated = true;
  final open = await h.aid.createRoom('Host', settings);
  expect(
    (await u.aid.directory()).any((l) => l.code == open),
    'public discovery',
  );
  await u.aid.joinRoom(open, 'Member', 'Volunteer');
  final pending = await u.aid.state(open);
  expect(
    pending.me.status == 'Pending' &&
        pending.people.isEmpty &&
        pending.room.history.isEmpty,
    'moderation hides activity',
  );
  Future<void> memberAction(String kind) => h.aid.act(
    open,
    Operation(
      kind: kind,
      target: pending.me.ref,
      amount: 0,
      item: 0,
      zone: '',
      note: '',
      nonce: kind,
    ),
  );
  await memberAction('admit');
  expect(
    (await u.aid.state(open)).me.status == 'Active',
    'membership approval',
  );
  await memberAction('remove');
  expect(!await accepted(u.aid.state(open)), 'revocation blocks membership');
  await memberAction('end');
  exit(0);
}
