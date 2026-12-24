// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureMembershipPolicycontrollerPolicyControllerHubConfigMonitoring({
  /// Specifies the list of backends Policy Controller will export to. Must be one of `CLOUD_MONITORING` or `PROMETHEUS`. Defaults to [`CLOUD_MONITORING`, `PROMETHEUS`]. Specifying an empty value `[]` disables metrics export.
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
