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

abstract class GuestKey
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuestKey._({
    this.id,
    required this.digest,
    required this.expires,
  });

  factory GuestKey({
    int? id,
    required String digest,
    required DateTime expires,
  }) = _GuestKeyImpl;

  factory GuestKey.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuestKey(
      id: jsonSerialization['id'] as int?,
      digest: jsonSerialization['digest'] as String,
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String digest;

  DateTime expires;

  /// Returns a shallow copy of this [GuestKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuestKey copyWith({
    int? id,
    String? digest,
    DateTime? expires,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuestKey',
      if (id != null) 'id': id,
      'digest': digest,
      'expires': expires.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuestKey',
      if (id != null) 'id': id,
      'digest': digest,
      'expires': expires.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuestKeyImpl extends GuestKey {
  _GuestKeyImpl({
    int? id,
    required String digest,
    required DateTime expires,
  }) : super._(
         id: id,
         digest: digest,
         expires: expires,
       );

  /// Returns a shallow copy of this [GuestKey]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuestKey copyWith({
    Object? id = _Undefined,
    String? digest,
    DateTime? expires,
  }) {
    return GuestKey(
      id: id is int? ? id : this.id,
      digest: digest ?? this.digest,
      expires: expires ?? this.expires,
    );
  }
}
