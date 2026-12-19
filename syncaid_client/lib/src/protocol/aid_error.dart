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

abstract class AidError
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  AidError._({required this.message});

  factory AidError({required String message}) = _AidErrorImpl;

  factory AidError.fromJson(Map<String, dynamic> jsonSerialization) {
    return AidError(message: jsonSerialization['message'] as String);
  }

  String message;

  /// Returns a shallow copy of this [AidError]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AidError copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AidError',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AidError',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'AidError(message: $message)';
  }
}

class _AidErrorImpl extends AidError {
  _AidErrorImpl({required String message}) : super._(message: message);

  /// Returns a shallow copy of this [AidError]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AidError copyWith({String? message}) {
    return AidError(message: message ?? this.message);
  }
}
