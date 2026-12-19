/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:syncaid_client/src/protocol/listing.dart' as _ioczaguh;
import 'action_key.dart' as _ijard6lc;
import 'activity.dart' as _i7ks6e6h;
import 'aid_error.dart' as _i0uz0y2d;
import 'delivery_receipt.dart' as _ir0au47i;
import 'delivery_task.dart' as _i4iq830c;
import 'dispute.dart' as _i3t9u0j8;
import 'guest_key.dart' as _ia3pkosp;
import 'invitation.dart' as _ix00wubs;
import 'listing.dart' as _ir9e9w84;
import 'loan.dart' as _i7jednjp;
import 'match_line.dart' as _iape738h;
import 'member_view.dart' as _iwpqxdug;
import 'need.dart' as _iftbrumb;
import 'operation.dart' as _i2djmz5t;
import 'resource_category.dart' as _ih4q0q5a;
import 'room.dart' as _ieflxecy;
import 'room_member.dart' as _ii94tgib;
import 'room_settings.dart' as _i9zp44w1;
import 'snapshot.dart' as _idxjk10n;
import 'supply_lot.dart' as _i7h6cko7;
export 'action_key.dart';
export 'activity.dart';
export 'aid_error.dart';
export 'delivery_receipt.dart';
export 'delivery_task.dart';
export 'dispute.dart';
export 'guest_key.dart';
export 'invitation.dart';
export 'listing.dart';
export 'loan.dart';
export 'match_line.dart';
export 'member_view.dart';
export 'need.dart';
export 'operation.dart';
export 'resource_category.dart';
export 'room.dart';
export 'room_member.dart';
export 'room_settings.dart';
export 'snapshot.dart';
export 'supply_lot.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ijard6lc.ActionKey>,
          _isc.getType<_i7ks6e6h.Activity>,
          _isc.getType<_i0uz0y2d.AidError>,
          _isc.getType<_ir0au47i.DeliveryReceipt>,
          _isc.getType<_i4iq830c.DeliveryTask>,
          _isc.getType<_i3t9u0j8.Dispute>,
          _isc.getType<_ia3pkosp.GuestKey>,
          _isc.getType<_ix00wubs.Invitation>,
          _isc.getType<_ir9e9w84.Listing>,
          _isc.getType<_i7jednjp.Loan>,
          _isc.getType<_iape738h.MatchLine>,
          _isc.getType<_iwpqxdug.MemberView>,
          _isc.getType<_iftbrumb.Need>,
          _isc.getType<_i2djmz5t.Operation>,
          _isc.getType<_ih4q0q5a.ResourceCategory>,
          _isc.getType<_ieflxecy.Room>,
          _isc.getType<_ii94tgib.RoomMember>,
          _isc.getType<_i9zp44w1.RoomSettings>,
          _isc.getType<_idxjk10n.Snapshot>,
          _isc.getType<_i7h6cko7.SupplyLot>,
          _isc.getType<_ijard6lc.ActionKey?>,
          _isc.getType<_i7ks6e6h.Activity?>,
          _isc.getType<_i0uz0y2d.AidError?>,
          _isc.getType<_ir0au47i.DeliveryReceipt?>,
          _isc.getType<_i4iq830c.DeliveryTask?>,
          _isc.getType<_i3t9u0j8.Dispute?>,
          _isc.getType<_ia3pkosp.GuestKey?>,
          _isc.getType<_ix00wubs.Invitation?>,
          _isc.getType<_ir9e9w84.Listing?>,
          _isc.getType<_i7jednjp.Loan?>,
          _isc.getType<_iape738h.MatchLine?>,
          _isc.getType<_iwpqxdug.MemberView?>,
          _isc.getType<_iftbrumb.Need?>,
          _isc.getType<_i2djmz5t.Operation?>,
          _isc.getType<_ih4q0q5a.ResourceCategory?>,
          _isc.getType<_ieflxecy.Room?>,
          _isc.getType<_ii94tgib.RoomMember?>,
          _isc.getType<_i9zp44w1.RoomSettings?>,
          _isc.getType<_idxjk10n.Snapshot?>,
          _isc.getType<_i7h6cko7.SupplyLot?>,
          _isc.getType<List<_i7h6cko7.SupplyLot>>,
          _isc.getType<List<_iftbrumb.Need>>,
          _isc.getType<List<_i4iq830c.DeliveryTask>>,
          _isc.getType<List<_i3t9u0j8.Dispute>>,
          _isc.getType<List<_i7ks6e6h.Activity>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ih4q0q5a.ResourceCategory>>,
          _isc.getType<List<_iwpqxdug.MemberView>>,
          _isc.getType<List<_iape738h.MatchLine>>,
          _isc.getType<List<_ioczaguh.Listing>>,
        ],
        modules: const [],
        classNames: const [
          'ActionKey',
          'Activity',
          'AidError',
          'DeliveryReceipt',
          'DeliveryTask',
          'Dispute',
          'GuestKey',
          'Invitation',
          'Listing',
          'Loan',
          'MatchLine',
          'MemberView',
          'Need',
          'Operation',
          'ResourceCategory',
          'Room',
          'RoomMember',
          'RoomSettings',
          'Snapshot',
          'SupplyLot',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ijard6lc.ActionKey) {
      return _ijard6lc.ActionKey.fromJson(data) as T;
    }
    if (t == _i7ks6e6h.Activity) {
      return _i7ks6e6h.Activity.fromJson(data) as T;
    }
    if (t == _i0uz0y2d.AidError) {
      return _i0uz0y2d.AidError.fromJson(data) as T;
    }
    if (t == _ir0au47i.DeliveryReceipt) {
      return _ir0au47i.DeliveryReceipt.fromJson(data) as T;
    }
    if (t == _i4iq830c.DeliveryTask) {
      return _i4iq830c.DeliveryTask.fromJson(data) as T;
    }
    if (t == _i3t9u0j8.Dispute) {
      return _i3t9u0j8.Dispute.fromJson(data) as T;
    }
    if (t == _ia3pkosp.GuestKey) {
      return _ia3pkosp.GuestKey.fromJson(data) as T;
    }
    if (t == _ix00wubs.Invitation) {
      return _ix00wubs.Invitation.fromJson(data) as T;
    }
    if (t == _ir9e9w84.Listing) {
      return _ir9e9w84.Listing.fromJson(data) as T;
    }
    if (t == _i7jednjp.Loan) {
      return _i7jednjp.Loan.fromJson(data) as T;
    }
    if (t == _iape738h.MatchLine) {
      return _iape738h.MatchLine.fromJson(data) as T;
    }
    if (t == _iwpqxdug.MemberView) {
      return _iwpqxdug.MemberView.fromJson(data) as T;
    }
    if (t == _iftbrumb.Need) {
      return _iftbrumb.Need.fromJson(data) as T;
    }
    if (t == _i2djmz5t.Operation) {
      return _i2djmz5t.Operation.fromJson(data) as T;
    }
    if (t == _ih4q0q5a.ResourceCategory) {
      return _ih4q0q5a.ResourceCategory.fromJson(data) as T;
    }
    if (t == _ieflxecy.Room) {
      return _ieflxecy.Room.fromJson(data) as T;
    }
    if (t == _ii94tgib.RoomMember) {
      return _ii94tgib.RoomMember.fromJson(data) as T;
    }
    if (t == _i9zp44w1.RoomSettings) {
      return _i9zp44w1.RoomSettings.fromJson(data) as T;
    }
    if (t == _idxjk10n.Snapshot) {
      return _idxjk10n.Snapshot.fromJson(data) as T;
    }
    if (t == _i7h6cko7.SupplyLot) {
      return _i7h6cko7.SupplyLot.fromJson(data) as T;
    }
    if (t == _isc.getType<_ijard6lc.ActionKey?>()) {
      return (data != null ? _ijard6lc.ActionKey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7ks6e6h.Activity?>()) {
      return (data != null ? _i7ks6e6h.Activity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0uz0y2d.AidError?>()) {
      return (data != null ? _i0uz0y2d.AidError.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir0au47i.DeliveryReceipt?>()) {
      return (data != null ? _ir0au47i.DeliveryReceipt.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4iq830c.DeliveryTask?>()) {
      return (data != null ? _i4iq830c.DeliveryTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3t9u0j8.Dispute?>()) {
      return (data != null ? _i3t9u0j8.Dispute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia3pkosp.GuestKey?>()) {
      return (data != null ? _ia3pkosp.GuestKey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix00wubs.Invitation?>()) {
      return (data != null ? _ix00wubs.Invitation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir9e9w84.Listing?>()) {
      return (data != null ? _ir9e9w84.Listing.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7jednjp.Loan?>()) {
      return (data != null ? _i7jednjp.Loan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iape738h.MatchLine?>()) {
      return (data != null ? _iape738h.MatchLine.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwpqxdug.MemberView?>()) {
      return (data != null ? _iwpqxdug.MemberView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iftbrumb.Need?>()) {
      return (data != null ? _iftbrumb.Need.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2djmz5t.Operation?>()) {
      return (data != null ? _i2djmz5t.Operation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih4q0q5a.ResourceCategory?>()) {
      return (data != null ? _ih4q0q5a.ResourceCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii94tgib.RoomMember?>()) {
      return (data != null ? _ii94tgib.RoomMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9zp44w1.RoomSettings?>()) {
      return (data != null ? _i9zp44w1.RoomSettings.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idxjk10n.Snapshot?>()) {
      return (data != null ? _idxjk10n.Snapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7h6cko7.SupplyLot?>()) {
      return (data != null ? _i7h6cko7.SupplyLot.fromJson(data) : null) as T;
    }
    if (t == List<_i7h6cko7.SupplyLot>) {
      return (data as List)
              .map((e) => deserialize<_i7h6cko7.SupplyLot>(e))
              .toList()
          as T;
    }
    if (t == List<_iftbrumb.Need>) {
      return (data as List).map((e) => deserialize<_iftbrumb.Need>(e)).toList()
          as T;
    }
    if (t == List<_i4iq830c.DeliveryTask>) {
      return (data as List)
              .map((e) => deserialize<_i4iq830c.DeliveryTask>(e))
              .toList()
          as T;
    }
    if (t == List<_i3t9u0j8.Dispute>) {
      return (data as List)
              .map((e) => deserialize<_i3t9u0j8.Dispute>(e))
              .toList()
          as T;
    }
    if (t == List<_i7ks6e6h.Activity>) {
      return (data as List)
              .map((e) => deserialize<_i7ks6e6h.Activity>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ih4q0q5a.ResourceCategory>) {
      return (data as List)
              .map((e) => deserialize<_ih4q0q5a.ResourceCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_iwpqxdug.MemberView>) {
      return (data as List)
              .map((e) => deserialize<_iwpqxdug.MemberView>(e))
              .toList()
          as T;
    }
    if (t == List<_iape738h.MatchLine>) {
      return (data as List)
              .map((e) => deserialize<_iape738h.MatchLine>(e))
              .toList()
          as T;
    }
    if (t == List<_ioczaguh.Listing>) {
      return (data as List)
              .map((e) => deserialize<_ioczaguh.Listing>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ijard6lc.ActionKey => 'ActionKey',
      _i7ks6e6h.Activity => 'Activity',
      _i0uz0y2d.AidError => 'AidError',
      _ir0au47i.DeliveryReceipt => 'DeliveryReceipt',
      _i4iq830c.DeliveryTask => 'DeliveryTask',
      _i3t9u0j8.Dispute => 'Dispute',
      _ia3pkosp.GuestKey => 'GuestKey',
      _ix00wubs.Invitation => 'Invitation',
      _ir9e9w84.Listing => 'Listing',
      _i7jednjp.Loan => 'Loan',
      _iape738h.MatchLine => 'MatchLine',
      _iwpqxdug.MemberView => 'MemberView',
      _iftbrumb.Need => 'Need',
      _i2djmz5t.Operation => 'Operation',
      _ih4q0q5a.ResourceCategory => 'ResourceCategory',
      _ieflxecy.Room => 'Room',
      _ii94tgib.RoomMember => 'RoomMember',
      _i9zp44w1.RoomSettings => 'RoomSettings',
      _idxjk10n.Snapshot => 'Snapshot',
      _i7h6cko7.SupplyLot => 'SupplyLot',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('syncaid.', '');
    }

    switch (data) {
      case _ijard6lc.ActionKey():
        return 'ActionKey';
      case _i7ks6e6h.Activity():
        return 'Activity';
      case _i0uz0y2d.AidError():
        return 'AidError';
      case _ir0au47i.DeliveryReceipt():
        return 'DeliveryReceipt';
      case _i4iq830c.DeliveryTask():
        return 'DeliveryTask';
      case _i3t9u0j8.Dispute():
        return 'Dispute';
      case _ia3pkosp.GuestKey():
        return 'GuestKey';
      case _ix00wubs.Invitation():
        return 'Invitation';
      case _ir9e9w84.Listing():
        return 'Listing';
      case _i7jednjp.Loan():
        return 'Loan';
      case _iape738h.MatchLine():
        return 'MatchLine';
      case _iwpqxdug.MemberView():
        return 'MemberView';
      case _iftbrumb.Need():
        return 'Need';
      case _i2djmz5t.Operation():
        return 'Operation';
      case _ih4q0q5a.ResourceCategory():
        return 'ResourceCategory';
      case _ieflxecy.Room():
        return 'Room';
      case _ii94tgib.RoomMember():
        return 'RoomMember';
      case _i9zp44w1.RoomSettings():
        return 'RoomSettings';
      case _idxjk10n.Snapshot():
        return 'Snapshot';
      case _i7h6cko7.SupplyLot():
        return 'SupplyLot';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'ActionKey') {
      return deserialize<_ijard6lc.ActionKey>(data['data']);
    }
    if (dataClassName == 'Activity') {
      return deserialize<_i7ks6e6h.Activity>(data['data']);
    }
    if (dataClassName == 'AidError') {
      return deserialize<_i0uz0y2d.AidError>(data['data']);
    }
    if (dataClassName == 'DeliveryReceipt') {
      return deserialize<_ir0au47i.DeliveryReceipt>(data['data']);
    }
    if (dataClassName == 'DeliveryTask') {
      return deserialize<_i4iq830c.DeliveryTask>(data['data']);
    }
    if (dataClassName == 'Dispute') {
      return deserialize<_i3t9u0j8.Dispute>(data['data']);
    }
    if (dataClassName == 'GuestKey') {
      return deserialize<_ia3pkosp.GuestKey>(data['data']);
    }
    if (dataClassName == 'Invitation') {
      return deserialize<_ix00wubs.Invitation>(data['data']);
    }
    if (dataClassName == 'Listing') {
      return deserialize<_ir9e9w84.Listing>(data['data']);
    }
    if (dataClassName == 'Loan') {
      return deserialize<_i7jednjp.Loan>(data['data']);
    }
    if (dataClassName == 'MatchLine') {
      return deserialize<_iape738h.MatchLine>(data['data']);
    }
    if (dataClassName == 'MemberView') {
      return deserialize<_iwpqxdug.MemberView>(data['data']);
    }
    if (dataClassName == 'Need') {
      return deserialize<_iftbrumb.Need>(data['data']);
    }
    if (dataClassName == 'Operation') {
      return deserialize<_i2djmz5t.Operation>(data['data']);
    }
    if (dataClassName == 'ResourceCategory') {
      return deserialize<_ih4q0q5a.ResourceCategory>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ieflxecy.Room>(data['data']);
    }
    if (dataClassName == 'RoomMember') {
      return deserialize<_ii94tgib.RoomMember>(data['data']);
    }
    if (dataClassName == 'RoomSettings') {
      return deserialize<_i9zp44w1.RoomSettings>(data['data']);
    }
    if (dataClassName == 'Snapshot') {
      return deserialize<_idxjk10n.Snapshot>(data['data']);
    }
    if (dataClassName == 'SupplyLot') {
      return deserialize<_i7h6cko7.SupplyLot>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'syncaid';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
