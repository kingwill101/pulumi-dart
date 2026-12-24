// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_subscription_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_core_subscription_subscription_args_doc}
class const SubscriptionArgs({
  /// The Alias name for the subscription. This provider will generate a new GUID if this is not supplied. Changing this forces a new Subscription to be created.
  final pulumi.Input<String?>? alias,

  /// The Azure Billing Scope ID. Can be a Microsoft Customer Account Billing Scope ID, a Microsoft Partner Account Billing Scope ID or an Enrollment Billing Scope ID.
  final pulumi.Input<String?>? billingScopeId,

  /// The ID of the Subscription. Changing this forces a new Subscription to be created.
  ///
  /// &gt; **NOTE:** This value can be specified only for adopting control of an existing Subscription, it cannot be used to provide a custom Subscription ID.
  ///
  /// &gt; **NOTE:** Either `billingScopeId` or `subscriptionId` has to be specified.
  final pulumi.Input<String?>? subscriptionId,

  /// The Name of the Subscription. This is the Display Name in the portal.
  required final pulumi.Input<String> subscriptionName,

  /// A mapping of tags to assign to the Subscription.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The workload type of the Subscription. Possible values are `Production` (default) and `DevTest`. Changing this forces a new Subscription to be created.
  final pulumi.Input<String?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'billingScopeId': ?billingScopeId,
      'subscriptionId': ?subscriptionId,
      'subscriptionName': subscriptionName,
      'tags': ?tags,
      'workload': ?workload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      billingScopeId: pulumi.decodeOptionalInput(
        map['billingScopeId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      subscriptionName: pulumi.decodeInput(
        map['subscriptionName'],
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
