// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_policyinsights_get_attestation_at_subscription_args_doc}
/// Arguments for getAttestationAtSubscription.
/// {@endtemplate}
/// {@macro pulumi_policyinsights_get_attestation_at_subscription_args_doc}
class const GetAttestationAtSubscriptionArgs({
  /// The name of the attestation.
  required final pulumi.Input<String> attestationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attestationName': attestationName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationName: pulumi.decodeInput(
        map['attestationName'],
        pulumi.decodeString,
      ),
    );
  }
}
