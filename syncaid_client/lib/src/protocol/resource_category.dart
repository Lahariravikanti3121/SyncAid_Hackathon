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

abstract class ResourceCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ResourceCategory._({
    required this.label,
    required this.unit,
    required this.reusable,
  });

  factory ResourceCategory({
    required String label,
    required String unit,
    required bool reusable,
  }) = _ResourceCategoryImpl;

  factory ResourceCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResourceCategory(
      label: jsonSerialization['label'] as String,
      unit: jsonSerialization['unit'] as String,
      reusable: _isc.BoolJsonExtension.fromJson(jsonSerialization['reusable']),
    );
  }

  String label;

  String unit;

  bool reusable;

  /// Returns a shallow copy of this [ResourceCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ResourceCategory copyWith({
    String? label,
    String? unit,
    bool? reusable,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ResourceCategory',
      'label': label,
      'unit': unit,
      'reusable': reusable,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ResourceCategory',
      'label': label,
      'unit': unit,
      'reusable': reusable,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ResourceCategoryImpl extends ResourceCategory {
  _ResourceCategoryImpl({
    required String label,
    required String unit,
    required bool reusable,
  }) : super._(
         label: label,
         unit: unit,
         reusable: reusable,
       );

  /// Returns a shallow copy of this [ResourceCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ResourceCategory copyWith({
    String? label,
    String? unit,
    bool? reusable,
  }) {
    return ResourceCategory(
      label: label ?? this.label,
      unit: unit ?? this.unit,
      reusable: reusable ?? this.reusable,
    );
  }
}
