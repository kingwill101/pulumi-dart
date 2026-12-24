// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pubsub_get_subscription_iam_policy_get_subscription_iam_policy_args_doc}
/// Arguments for getSubscriptionIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_pubsub_get_subscription_iam_policy_get_subscription_iam_policy_args_doc}
class const GetSubscriptionIamPolicyArgs({
  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The subscription name or id to bind to attach IAM policy to.
  required final pulumi.Input<String> subscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'subscription': subscription};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subscription: pulumi.decodeInput(
        map['subscription'],
        pulumi.decodeString,
      ),
    );
  }
}
