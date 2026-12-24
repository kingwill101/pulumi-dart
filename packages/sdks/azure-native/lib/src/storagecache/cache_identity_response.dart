// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_identity_response_user_assigned_identities.dart';

/// Cache identity properties.
class const CacheIdentityResponse({
  /// The principal ID for the system-assigned identity of the cache.
  required final pulumi.Input<String> principalId,

  /// The tenant ID associated with the cache.
  required final pulumi.Input<String> tenantId,

  /// The type of identity used for the cache
  final pulumi.Input<String?>? type,

  /// A dictionary where each key is a user assigned identity resource ID, and each key's value is an empty dictionary.
  final pulumi.Input<Map<String, CacheIdentityResponseUserAssignedIdentities>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, CacheIdentityResponseUserAssignedIdentities>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  CacheIdentityResponseUserAssignedIdentities,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          CacheIdentityResponseUserAssignedIdentities.fromMap,
        ),
      ),
    );
  }
}
