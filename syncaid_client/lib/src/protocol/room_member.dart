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

abstract class RoomMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomMember._({
    this.id,
    required this.roomId,
    required this.guestId,
    required this.nick,
    required this.role,
    required this.status,
    required this.zone,
    required this.capacity,
    required this.ready,
  });

  factory RoomMember({
    int? id,
    required int roomId,
    required int guestId,
    required String nick,
    required String role,
    required String status,
    required String zone,
    required int capacity,
    required bool ready,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      guestId: jsonSerialization['guestId'] as int,
      nick: jsonSerialization['nick'] as String,
      role: jsonSerialization['role'] as String,
      status: jsonSerialization['status'] as String,
      zone: jsonSerialization['zone'] as String,
      capacity: jsonSerialization['capacity'] as int,
      ready: _isc.BoolJsonExtension.fromJson(jsonSerialization['ready']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int guestId;

  String nick;

  String role;

  String status;

  String zone;

  int capacity;

  bool ready;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomMember copyWith({
    int? id,
    int? roomId,
    int? guestId,
    String? nick,
    String? role,
    String? status,
    String? zone,
    int? capacity,
    bool? ready,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id,
      'roomId': roomId,
      'guestId': guestId,
      'nick': nick,
      'role': role,
      'status': status,
      'zone': zone,
      'capacity': capacity,
      'ready': ready,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id,
      'roomId': roomId,
      'guestId': guestId,
      'nick': nick,
      'role': role,
      'status': status,
      'zone': zone,
      'capacity': capacity,
      'ready': ready,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    int? id,
    required int roomId,
    required int guestId,
    required String nick,
    required String role,
    required String status,
    required String zone,
    required int capacity,
    required bool ready,
  }) : super._(
         id: id,
         roomId: roomId,
         guestId: guestId,
         nick: nick,
         role: role,
         status: status,
         zone: zone,
         capacity: capacity,
         ready: ready,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomMember copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? guestId,
    String? nick,
    String? role,
    String? status,
    String? zone,
    int? capacity,
    bool? ready,
  }) {
    return RoomMember(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      guestId: guestId ?? this.guestId,
      nick: nick ?? this.nick,
      role: role ?? this.role,
      status: status ?? this.status,
      zone: zone ?? this.zone,
      capacity: capacity ?? this.capacity,
      ready: ready ?? this.ready,
    );
  }
}
