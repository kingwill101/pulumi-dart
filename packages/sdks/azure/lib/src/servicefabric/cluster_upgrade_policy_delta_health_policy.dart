// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterUpgradePolicyDeltaHealthPolicy({
  /// Specifies the maximum tolerated percentage of delta unhealthy applications that can have aggregated health states of error. If the current unhealthy applications do not respect the percentage relative to the state at the beginning of the upgrade, the cluster is unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? maxDeltaUnhealthyApplicationsPercent,

  /// Specifies the maximum tolerated percentage of delta unhealthy nodes that can have aggregated health states of error. If the current unhealthy nodes do not respect the percentage relative to the state at the beginning of the upgrade, the cluster is unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? maxDeltaUnhealthyNodesPercent,

  /// Specifies the maximum tolerated percentage of upgrade domain delta unhealthy nodes that can have aggregated health state of error. If there is any upgrade domain where the current unhealthy nodes do not respect the percentage relative to the state at the beginning of the upgrade, the cluster is unhealthy. Defaults to `0`.
  final pulumi.Input<int?>? maxUpgradeDomainDeltaUnhealthyNodesPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDeltaUnhealthyApplicationsPercent':
          ?maxDeltaUnhealthyApplicationsPercent,
      'maxDeltaUnhealthyNodesPercent': ?maxDeltaUnhealthyNodesPercent,
      'maxUpgradeDomainDeltaUnhealthyNodesPercent':
          ?maxUpgradeDomainDeltaUnhealthyNodesPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDeltaUnhealthyApplicationsPercent: pulumi.decodeOptionalInput(
        map['maxDeltaUnhealthyApplicationsPercent'],
        pulumi.decodeInt,
      ),
      maxDeltaUnhealthyNodesPercent: pulumi.decodeOptionalInput(
        map['maxDeltaUnhealthyNodesPercent'],
        pulumi.decodeInt,
      ),
      maxUpgradeDomainDeltaUnhealthyNodesPercent: pulumi.decodeOptionalInput(
        map['maxUpgradeDomainDeltaUnhealthyNodesPercent'],
        pulumi.decodeInt,
      ),
    );
  }
}
