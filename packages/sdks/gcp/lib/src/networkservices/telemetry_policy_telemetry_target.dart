// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TelemetryPolicyTelemetryTarget({
  /// Lists references to the resources that are targeted by the policy.
  /// Types of resources supported:
  /// - `run.googleapis.com/`
  /// - `compute.googleapis.com/`
  /// - `networkservices.googleapis.com/`
  /// The format must be the full resource name of a supported resource.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resources': resources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
