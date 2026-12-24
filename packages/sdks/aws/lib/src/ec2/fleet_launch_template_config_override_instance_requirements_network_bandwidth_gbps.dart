// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkBandwidthGbps({
  /// The maximum amount of network bandwidth, in Gbps. To specify no maximum limit, omit this parameter.
  final pulumi.Input<double?>? max,

  /// The minimum amount of network bandwidth, in Gbps. To specify no minimum limit, omit this parameter.
  final pulumi.Input<double?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeNumber),
    );
  }
}
