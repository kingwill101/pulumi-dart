// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_identity_type.dart';

/// Cache identity properties.
class const CacheIdentity({
  /// The type of identity used for the cache
  final pulumi.Input<CacheIdentityType?>? type,

  /// A dictionary where each key is a user assigned identity resource ID, and each key's value is an empty dictionary.
  final pulumi.Input<List<String>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<CacheIdentityType, String>(
        type,
        (value) => value.wireValue,
      ),
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        CacheIdentityType.fromValue,
      ),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
