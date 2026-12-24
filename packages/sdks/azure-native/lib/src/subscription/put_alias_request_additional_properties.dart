// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Put subscription additional properties.
class const PutAliasRequestAdditionalProperties({
  /// Management group Id for the subscription.
  final pulumi.Input<String?>? managementGroupId,

  /// Owner Id of the subscription
  final pulumi.Input<String?>? subscriptionOwnerId,

  /// Tenant Id of the subscription
  final pulumi.Input<String?>? subscriptionTenantId,

  /// Tags for the subscription
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': ?managementGroupId,
      'subscriptionOwnerId': ?subscriptionOwnerId,
      'subscriptionTenantId': ?subscriptionTenantId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      subscriptionOwnerId: pulumi.decodeOptionalInput(
        map['subscriptionOwnerId'],
        pulumi.decodeString,
      ),
      subscriptionTenantId: pulumi.decodeOptionalInput(
        map['subscriptionTenantId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
