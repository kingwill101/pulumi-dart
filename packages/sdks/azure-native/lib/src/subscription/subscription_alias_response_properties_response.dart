// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Put subscription creation result properties.
class const SubscriptionAliasResponsePropertiesResponse({
  /// The accept ownership state of the resource.
  required final pulumi.Input<String> acceptOwnershipState,

  /// Url to accept ownership of the subscription.
  required final pulumi.Input<String> acceptOwnershipUrl,

  /// Billing scope of the subscription.
  /// For CustomerLed and FieldLed - /billingAccounts/{billingAccountName}/billingProfiles/{billingProfileName}/invoiceSections/{invoiceSectionName}
  /// For PartnerLed - /billingAccounts/{billingAccountName}/customers/{customerName}
  /// For Legacy EA - /billingAccounts/{billingAccountName}/enrollmentAccounts/{enrollmentAccountName}
  final pulumi.Input<String?>? billingScope,

  /// Created Time
  final pulumi.Input<String?>? createdTime,

  /// The display name of the subscription.
  final pulumi.Input<String?>? displayName,

  /// The Management Group Id.
  final pulumi.Input<String?>? managementGroupId,

  /// The provisioning state of the resource.
  required final pulumi.Input<String> provisioningState,

  /// Reseller Id
  final pulumi.Input<String?>? resellerId,

  /// Newly created subscription Id.
  required final pulumi.Input<String> subscriptionId,

  /// Owner Id of the subscription
  final pulumi.Input<String?>? subscriptionOwnerId,

  /// Tags for the subscription
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workload type of the subscription. It can be either Production or DevTest.
  final pulumi.Input<String?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptOwnershipState': acceptOwnershipState,
      'acceptOwnershipUrl': acceptOwnershipUrl,
      'billingScope': ?billingScope,
      'createdTime': ?createdTime,
      'displayName': ?displayName,
      'managementGroupId': ?managementGroupId,
      'provisioningState': provisioningState,
      'resellerId': ?resellerId,
      'subscriptionId': subscriptionId,
      'subscriptionOwnerId': ?subscriptionOwnerId,
      'tags': ?tags,
      'workload': ?workload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptOwnershipState: pulumi.decodeInput(
        map['acceptOwnershipState'],
        pulumi.decodeString,
      ),
      acceptOwnershipUrl: pulumi.decodeInput(
        map['acceptOwnershipUrl'],
        pulumi.decodeString,
      ),
      billingScope: pulumi.decodeOptionalInput(
        map['billingScope'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resellerId: pulumi.decodeOptionalInput(
        map['resellerId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionOwnerId: pulumi.decodeOptionalInput(
        map['subscriptionOwnerId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workload: pulumi.decodeOptionalInput(
        map['workload'],
        pulumi.decodeString,
      ),
    );
  }
}
