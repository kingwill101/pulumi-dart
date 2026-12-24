// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_cost_analysis_response.dart';

/// The metrics profile for the ManagedCluster.
class const ManagedClusterMetricsProfileResponse({
  /// The configuration for detailed per-Kubernetes resource cost analysis.
  final pulumi.Input<ManagedClusterCostAnalysisResponse?>? costAnalysis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costAnalysis':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterCostAnalysisResponse,
            Map<String, dynamic>
          >(costAnalysis, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costAnalysis: pulumi.decodeOptionalObjectInput(
        map['costAnalysis'],
        ManagedClusterCostAnalysisResponse.fromMap,
      ),
    );
  }
}
