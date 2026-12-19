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
import 'activity.dart' as _i7ks6e6h;
import 'delivery_task.dart' as _i4iq830c;
import 'dispute.dart' as _i3t9u0j8;
import 'need.dart' as _iftbrumb;
import 'room_settings.dart' as _i9zp44w1;
import 'supply_lot.dart' as _i7h6cko7;

abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Room._({
    this.id,
    required this.code,
    required this.visible,
    required this.settings,
    required this.phase,
    required this.revision,
    required this.created,
    this.ended,
    required this.lots,
    required this.needs,
    required this.tasks,
    required this.disputes,
    required this.history,
  });

  factory Room({
    int? id,
    required String code,
    required bool visible,
    required _i9zp44w1.RoomSettings settings,
    required String phase,
    required int revision,
    required DateTime created,
    DateTime? ended,
    required List<_i7h6cko7.SupplyLot> lots,
    required List<_iftbrumb.Need> needs,
    required List<_i4iq830c.DeliveryTask> tasks,
    required List<_i3t9u0j8.Dispute> disputes,
    required List<_i7ks6e6h.Activity> history,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      visible: _isc.BoolJsonExtension.fromJson(jsonSerialization['visible']),
      settings: _i2rqtwr5.Protocol().deserialize<_i9zp44w1.RoomSettings>(
        jsonSerialization['settings'],
      ),
      phase: jsonSerialization['phase'] as String,
      revision: jsonSerialization['revision'] as int,
      created: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['created'],
      ),
      ended: jsonSerialization['ended'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['ended']),
      lots: _i2rqtwr5.Protocol().deserialize<List<_i7h6cko7.SupplyLot>>(
        jsonSerialization['lots'],
      ),
      needs: _i2rqtwr5.Protocol().deserialize<List<_iftbrumb.Need>>(
        jsonSerialization['needs'],
      ),
      tasks: _i2rqtwr5.Protocol().deserialize<List<_i4iq830c.DeliveryTask>>(
        jsonSerialization['tasks'],
      ),
      disputes: _i2rqtwr5.Protocol().deserialize<List<_i3t9u0j8.Dispute>>(
        jsonSerialization['disputes'],
      ),
      history: _i2rqtwr5.Protocol().deserialize<List<_i7ks6e6h.Activity>>(
        jsonSerialization['history'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  bool visible;

  _i9zp44w1.RoomSettings settings;

  String phase;

  int revision;

  DateTime created;

  DateTime? ended;

  List<_i7h6cko7.SupplyLot> lots;

  List<_iftbrumb.Need> needs;

  List<_i4iq830c.DeliveryTask> tasks;

  List<_i3t9u0j8.Dispute> disputes;

  List<_i7ks6e6h.Activity> history;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    int? id,
    String? code,
    bool? visible,
    _i9zp44w1.RoomSettings? settings,
    String? phase,
    int? revision,
    DateTime? created,
    DateTime? ended = const _isc.$UndefinedDateTime(),
    List<_i7h6cko7.SupplyLot>? lots,
    List<_iftbrumb.Need>? needs,
    List<_i4iq830c.DeliveryTask>? tasks,
    List<_i3t9u0j8.Dispute>? disputes,
    List<_i7ks6e6h.Activity>? history,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'visible': visible,
      'settings': settings.toJson(),
      'phase': phase,
      'revision': revision,
      'created': created.toJson(),
      if (ended != null) 'ended': ended?.toJson(),
      'lots': lots.toJson(valueToJson: (v) => v.toJson()),
      'needs': needs.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'disputes': disputes.toJson(valueToJson: (v) => v.toJson()),
      'history': history.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'visible': visible,
      'settings': settings.toJsonForProtocol(),
      'phase': phase,
      'revision': revision,
      'created': created.toJson(),
      if (ended != null) 'ended': ended?.toJson(),
      'lots': lots.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'needs': needs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'disputes': disputes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'history': history.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required String code,
    required bool visible,
    required _i9zp44w1.RoomSettings settings,
    required String phase,
    required int revision,
    required DateTime created,
    DateTime? ended,
    required List<_i7h6cko7.SupplyLot> lots,
    required List<_iftbrumb.Need> needs,
    required List<_i4iq830c.DeliveryTask> tasks,
    required List<_i3t9u0j8.Dispute> disputes,
    required List<_i7ks6e6h.Activity> history,
  }) : super._(
         id: id,
         code: code,
         visible: visible,
         settings: settings,
         phase: phase,
         revision: revision,
         created: created,
         ended: ended,
         lots: lots,
         needs: needs,
         tasks: tasks,
         disputes: disputes,
         history: history,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? code,
    bool? visible,
    _i9zp44w1.RoomSettings? settings,
    String? phase,
    int? revision,
    DateTime? created,
    DateTime? ended = const _isc.$UndefinedDateTime(),
    List<_i7h6cko7.SupplyLot>? lots,
    List<_iftbrumb.Need>? needs,
    List<_i4iq830c.DeliveryTask>? tasks,
    List<_i3t9u0j8.Dispute>? disputes,
    List<_i7ks6e6h.Activity>? history,
  }) {
    return Room(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      visible: visible ?? this.visible,
      settings: settings ?? this.settings.copyWith(),
      phase: phase ?? this.phase,
      revision: revision ?? this.revision,
      created: created ?? this.created,
      ended: ended is _isc.UndefinedSentinel ? this.ended : ended,
      lots: lots ?? this.lots.map((e0) => e0.copyWith()).toList(),
      needs: needs ?? this.needs.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      disputes: disputes ?? this.disputes.map((e0) => e0.copyWith()).toList(),
      history: history ?? this.history.map((e0) => e0.copyWith()).toList(),
    );
  }
}
