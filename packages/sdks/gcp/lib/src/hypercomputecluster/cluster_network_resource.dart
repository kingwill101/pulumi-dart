// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_network_resource_config.dart';
import 'cluster_network_resource_network.dart';

class const ClusterNetworkResource({
  /// Describes how a network resource should be initialized. Each network resource
  /// can either be imported from an existing Google Cloud resource or initialized
  /// when the cluster is created.
  /// Structure is documented below.
  final pulumi.Input<ClusterNetworkResourceConfig?>? config,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> id,

  /// (Output)
  /// A reference to a [VPC network](https://cloud.google.com/vpc/docs/vpc) in
  /// Google Compute Engine.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterNetworkResourceNetwork>?>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworkResourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'id': id,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNetworkResourceNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNetworkResourceNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ClusterNetworkResourceConfig.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterNetworkResourceNetwork.fromMap,
        ),
      ),
    );
  }
}
