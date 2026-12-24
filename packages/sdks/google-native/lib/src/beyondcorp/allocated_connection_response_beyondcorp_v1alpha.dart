// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocated connection of the AppGateway.
class const AllocatedConnectionResponseBeyondcorpV1alpha({
  /// The ingress port of an allocated connection
  required final pulumi.Input<int> ingressPort,

  /// The PSC uri of an allocated connection
  required final pulumi.Input<String> pscUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ingressPort': ingressPort, 'pscUri': pscUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressPort: pulumi.decodeInput(map['ingressPort'], pulumi.decodeInt),
      pscUri: pulumi.decodeInput(map['pscUri'], pulumi.decodeString),
    );
  }
}
