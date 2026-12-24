// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Subscription resources.
class const SubscriptionState({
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
  final pulumi.Input<String?>? subscriptionName,

  /// A mapping of tags to assign to the Subscription.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Tenant to which the subscription belongs.
  final pulumi.Input<String?>? tenantId,

  /// The workload type of the Subscription. Possible values are `Production` (default) and `DevTest`. Changing this forces a new Subscription to be created.
  final pulumi.Input<String?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'billingScopeId': ?billingScopeId,
      'subscriptionId': ?subscriptionId,
      'subscriptionName': ?subscriptionName,
      'tags': ?tags,
      'tenantId': ?tenantId,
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
      subscriptionName: pulumi.decodeOptionalInput(
        map['subscriptionName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      workload: pulumi.decodeOptionalInput(
        map['workload'],
        pulumi.decodeString,
      ),
    );
  }
}
