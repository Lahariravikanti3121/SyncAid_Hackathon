/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:syncaid_client/src/protocol/protocol.dart' as _i2rqtwr5;
import 'match_line.dart' as _iape738h;
import 'member_view.dart' as _iwpqxdug;
import 'room.dart' as _ieflxecy;

abstract class Snapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Snapshot._({
    required this.room,
    required this.me,
    required this.people,
    required this.plan,
  });

  factory Snapshot({
    required _ieflxecy.Room room,
    required _iwpqxdug.MemberView me,
    required List<_iwpqxdug.MemberView> people,
    required List<_iape738h.MatchLine> plan,
  }) = _SnapshotImpl;

  factory Snapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return Snapshot(
      room: _i2rqtwr5.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      me: _i2rqtwr5.Protocol().deserialize<_iwpqxdug.MemberView>(
        jsonSerialization['me'],
      ),
      people: _i2rqtwr5.Protocol().deserialize<List<_iwpqxdug.MemberView>>(
        jsonSerialization['people'],
      ),
      plan: _i2rqtwr5.Protocol().deserialize<List<_iape738h.MatchLine>>(
        jsonSerialization['plan'],
      ),
    );
  }

  _ieflxecy.Room room;

  _iwpqxdug.MemberView me;

  List<_iwpqxdug.MemberView> people;

  List<_iape738h.MatchLine> plan;

  /// Returns a shallow copy of this [Snapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Snapshot copyWith({
    _ieflxecy.Room? room,
    _iwpqxdug.MemberView? me,
    List<_iwpqxdug.MemberView>? people,
    List<_iape738h.MatchLine>? plan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Snapshot',
      'room': room.toJson(),
      'me': me.toJson(),
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'plan': plan.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Snapshot',
      'room': room.toJsonForProtocol(),
      'me': me.toJsonForProtocol(),
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'plan': plan.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SnapshotImpl extends Snapshot {
  _SnapshotImpl({
    required _ieflxecy.Room room,
    required _iwpqxdug.MemberView me,
    required List<_iwpqxdug.MemberView> people,
    required List<_iape738h.MatchLine> plan,
  }) : super._(
         room: room,
         me: me,
         people: people,
         plan: plan,
       );

  /// Returns a shallow copy of this [Snapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Snapshot copyWith({
    _ieflxecy.Room? room,
    _iwpqxdug.MemberView? me,
    List<_iwpqxdug.MemberView>? people,
    List<_iape738h.MatchLine>? plan,
  }) {
    return Snapshot(
      room: room ?? this.room.copyWith(),
      me: me ?? this.me.copyWith(),
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      plan: plan ?? this.plan.map((e0) => e0.copyWith()).toList(),
    );
  }
}
