// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterNetwork({
  /// Network spec of the cluster.
  /// Structure is documented below.
  required final pulumi.Input<String> network,

  /// The name of the subnetwork in the above network to create the cluster.
  /// If not specified:
  /// * for auto mode VPC, the subnet in corresponding region is auto-selected;
  /// * for custom mode VPC, a new subnet will be automatically created.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network, 'subnetwork': ?subnetwork};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
