// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Session pool ingress configuration.
class const SessionIngressResponse({
  /// Target port in containers for traffic from ingress
  final pulumi.Input<int?>? targetPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetPort': ?targetPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetPort: pulumi.decodeOptionalInput(
        map['targetPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
