// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_peering_timeouts.dart';

/// Input properties used for looking up and filtering ClusterPeering resources.
class const ClusterPeeringState({
  /// List of DSQL Cluster ARNs to be peered to this cluster.
  final pulumi.Input<List<String>?>? clusters,

  /// DSQL Cluster Identifier.
  final pulumi.Input<String?>? identifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<ClusterPeeringTimeouts?>? timeouts,

  /// Witness region for a multi-region cluster.
  final pulumi.Input<String?>? witnessRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusters': ?clusters,
      'identifier': ?identifier,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterPeeringTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'witnessRegion': ?witnessRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusters: pulumi.decodeOptionalInput(
        map['clusters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ClusterPeeringTimeouts.fromMap,
      ),
      witnessRegion: pulumi.decodeOptionalInput(
        map['witnessRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
