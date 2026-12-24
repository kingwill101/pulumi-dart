// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_affinity_response.dart';

/// Affinity is a group of cluster affinity scheduling rules. More to be added.
class const AffinityResponse({
  /// ClusterAffinity contains cluster affinity scheduling rules for the selected resources.
  final pulumi.Input<ClusterAffinityResponse?>? clusterAffinity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAffinityResponse,
            Map<String, dynamic>
          >(clusterAffinity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterAffinity: pulumi.decodeOptionalObjectInput(
        map['clusterAffinity'],
        ClusterAffinityResponse.fromMap,
      ),
    );
  }
}
