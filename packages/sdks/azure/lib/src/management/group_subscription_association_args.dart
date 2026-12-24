// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_group_subscription_association_group_subscription_association_args_doc}
/// The set of arguments for GroupSubscriptionAssociation.
/// {@endtemplate}
/// {@macro pulumi_management_group_subscription_association_group_subscription_association_args_doc}
class const GroupSubscriptionAssociationArgs({
  /// The ID of the Management Group to associate the Subscription with. Changing this forces a new Management to be created.
  required final pulumi.Input<String> managementGroupId,

  /// The ID of the Subscription to be associated with the Management Group. Changing this forces a new Management to be created.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
