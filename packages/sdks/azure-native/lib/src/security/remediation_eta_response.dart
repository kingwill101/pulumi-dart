// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ETA (estimated time of arrival) for remediation
class const RemediationEtaResponse({
  /// ETA for remediation.
  required final pulumi.Input<String> eta,

  /// Justification for change of Eta.
  required final pulumi.Input<String> justification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eta': eta, 'justification': justification};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eta: pulumi.decodeInput(map['eta'], pulumi.decodeString),
      justification: pulumi.decodeInput(
        map['justification'],
        pulumi.decodeString,
      ),
    );
  }
}
