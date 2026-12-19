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

abstract class Invitation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Invitation._({
    this.id,
    required this.roomId,
    required this.digest,
    required this.role,
    required this.expires,
  });

  factory Invitation({
    int? id,
    required int roomId,
    required String digest,
    required String role,
    required DateTime expires,
  }) = _InvitationImpl;

  factory Invitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Invitation(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      digest: jsonSerialization['digest'] as String,
      role: jsonSerialization['role'] as String,
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String digest;

  String role;

  DateTime expires;

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Invitation copyWith({
    int? id,
    int? roomId,
    String? digest,
    String? role,
    DateTime? expires,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Invitation',
      if (id != null) 'id': id,
      'roomId': roomId,
      'digest': digest,
      'role': role,
      'expires': expires.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Invitation',
      if (id != null) 'id': id,
      'roomId': roomId,
      'digest': digest,
      'role': role,
      'expires': expires.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InvitationImpl extends Invitation {
  _InvitationImpl({
    int? id,
    required int roomId,
    required String digest,
    required String role,
    required DateTime expires,
  }) : super._(
         id: id,
         roomId: roomId,
         digest: digest,
         role: role,
         expires: expires,
       );

  /// Returns a shallow copy of this [Invitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Invitation copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? digest,
    String? role,
    DateTime? expires,
  }) {
    return Invitation(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      digest: digest ?? this.digest,
      role: role ?? this.role,
      expires: expires ?? this.expires,
    );
  }
}
