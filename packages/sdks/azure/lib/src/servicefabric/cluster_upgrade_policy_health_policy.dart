// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterUpgradePolicyHealthPolicy({
  /// Specifies the maximum tolerated percentage of applications that can have aggregated health state of error. If the upgrade exceeds this percentage, the cluster is unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? maxUnhealthyApplicationsPercent,

  /// Specifies the maximum tolerated percentage of nodes that can have aggregated health states of error. If an upgrade exceeds this percentage, the cluster is unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? maxUnhealthyNodesPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnhealthyApplicationsPercent': ?maxUnhealthyApplicationsPercent,
      'maxUnhealthyNodesPercent': ?maxUnhealthyNodesPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnhealthyApplicationsPercent: pulumi.decodeOptionalInput(
        map['maxUnhealthyApplicationsPercent'],
        pulumi.decodeInt,
      ),
      maxUnhealthyNodesPercent: pulumi.decodeOptionalInput(
        map['maxUnhealthyNodesPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
