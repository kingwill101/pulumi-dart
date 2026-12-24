// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network describes the GCP network used to create workers in.
class const NetworkResponse({
  /// Network on which the workers are created. "default" network is used if empty.
  required final pulumi.Input<String> network,

  /// Project id containing the defined network and subnetwork. For a peered VPC, this will be the same as the project_id in which the workers are created. For a shared VPC, this will be the project sharing the network with the project_id project in which workers will be created. For custom workers with no VPC, this will be the same as project_id.
  required final pulumi.Input<String> project,

  /// Subnetwork on which the workers are created. "default" subnetwork is used if empty.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network': network,
      'project': project,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
