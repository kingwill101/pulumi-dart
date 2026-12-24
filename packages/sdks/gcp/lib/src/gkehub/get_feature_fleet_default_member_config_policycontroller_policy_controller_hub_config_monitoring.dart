// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigMonitoring({
  /// Specifies the list of backends Policy Controller will export to. An empty list would effectively disable metrics export. Possible values: ["MONITORING_BACKEND_UNSPECIFIED", "PROMETHEUS", "CLOUD_MONITORING"]
  required final pulumi.Input<List<String>> backends,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'backends': backends};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeInput(
        map['backends'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
