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

abstract class ActionKey
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionKey._({
    this.id,
    required this.roomId,
    required this.guestId,
    required this.nonce,
    required this.fingerprint,
  });

  factory ActionKey({
    int? id,
    required int roomId,
    required int guestId,
    required String nonce,
    required String fingerprint,
  }) = _ActionKeyImpl;

  factory ActionKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionKey(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      guestId: jsonSerialization['guestId'] as int,
      nonce: jsonSerialization['nonce'] as String,
      fingerprint: jsonSerialization['fingerprint'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int guestId;

  String nonce;

  String fingerprint;

  /// Returns a shallow copy of this [ActionKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionKey copyWith({
    int? id,
    int? roomId,
    int? guestId,
    String? nonce,
    String? fingerprint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionKey',
      if (id != null) 'id': id,
      'roomId': roomId,
      'guestId': guestId,
      'nonce': nonce,
      'fingerprint': fingerprint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionKey',
      if (id != null) 'id': id,
      'roomId': roomId,
      'guestId': guestId,
      'nonce': nonce,
      'fingerprint': fingerprint,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionKeyImpl extends ActionKey {
  _ActionKeyImpl({
    int? id,
    required int roomId,
    required int guestId,
    required String nonce,
    required String fingerprint,
  }) : super._(
         id: id,
         roomId: roomId,
         guestId: guestId,
         nonce: nonce,
         fingerprint: fingerprint,
       );

  /// Returns a shallow copy of this [ActionKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionKey copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? guestId,
    String? nonce,
    String? fingerprint,
  }) {
    return ActionKey(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      guestId: guestId ?? this.guestId,
      nonce: nonce ?? this.nonce,
      fingerprint: fingerprint ?? this.fingerprint,
    );
  }
}
