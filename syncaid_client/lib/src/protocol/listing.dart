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

abstract class Listing
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Listing._({
    required this.code,
    required this.title,
    required this.venue,
    required this.purpose,
  });

  factory Listing({
    required String code,
    required String title,
    required String venue,
    required String purpose,
  }) = _ListingImpl;

  factory Listing.fromJson(Map<String, dynamic> jsonSerialization) {
    return Listing(
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      venue: jsonSerialization['venue'] as String,
      purpose: jsonSerialization['purpose'] as String,
    );
  }

  String code;

  String title;

  String venue;

  String purpose;

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Listing copyWith({
    String? code,
    String? title,
    String? venue,
    String? purpose,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Listing',
      'code': code,
      'title': title,
      'venue': venue,
      'purpose': purpose,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Listing',
      'code': code,
      'title': title,
      'venue': venue,
      'purpose': purpose,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ListingImpl extends Listing {
  _ListingImpl({
    required String code,
    required String title,
    required String venue,
    required String purpose,
  }) : super._(
         code: code,
         title: title,
         venue: venue,
         purpose: purpose,
       );

  /// Returns a shallow copy of this [Listing]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Listing copyWith({
    String? code,
    String? title,
    String? venue,
    String? purpose,
  }) {
    return Listing(
      code: code ?? this.code,
      title: title ?? this.title,
      venue: venue ?? this.venue,
      purpose: purpose ?? this.purpose,
    );
  }
}
