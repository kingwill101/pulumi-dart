// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_subscription_rai_policy_args_doc}
/// Arguments for getSubscriptionRaiPolicy.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_subscription_rai_policy_args_doc}
class const GetSubscriptionRaiPolicyArgs({
  /// The name of the RaiPolicy associated with the Cognitive Services Account
  required final pulumi.Input<String> raiPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'raiPolicyName': raiPolicyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      raiPolicyName: pulumi.decodeInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
