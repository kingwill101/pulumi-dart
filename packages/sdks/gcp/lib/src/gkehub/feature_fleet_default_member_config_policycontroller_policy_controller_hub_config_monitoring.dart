// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring({
  /// Specifies the list of backends Policy Controller will export to. An empty list would effectively disable metrics export.
  /// Each value may be one of: `MONITORING_BACKEND_UNSPECIFIED`, `PROMETHEUS`, `CLOUD_MONITORING`.
  final pulumi.Input<List<String>?>? backends,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backends': ?backends};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
