// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_cost_analysis.dart';

/// The metrics profile for the ManagedCluster.
class const ManagedClusterMetricsProfile({
  /// The configuration for detailed per-Kubernetes resource cost analysis.
  final pulumi.Input<ManagedClusterCostAnalysis?>? costAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterCostAnalysis,
            Map<String, dynamic>
          >(costAnalysis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costAnalysis: pulumi.decodeOptionalObjectInput(
        map['costAnalysis'],
        ManagedClusterCostAnalysis.fromMap,
      ),
    );
  }
}
