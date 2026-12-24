// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_remediation_at_subscription_args_doc}
/// Arguments for getRemediationAtSubscription.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_remediation_at_subscription_args_doc}
class const GetRemediationAtSubscriptionArgs({
  /// The name of the remediation.
  required final pulumi.Input<String> remediationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remediationName': remediationName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationName: pulumi.decodeInput(
        map['remediationName'],
        pulumi.decodeString,
      ),
    );
  }
}
