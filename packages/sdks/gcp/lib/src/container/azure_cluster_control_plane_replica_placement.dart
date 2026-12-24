// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterControlPlaneReplicaPlacement({
  /// For a given replica, the Azure availability zone where to provision the control plane VM and the ETCD disk.
  required final pulumi.Input<String> azureAvailabilityZone,

  /// For a given replica, the ARM ID of the subnet where the control plane VM is deployed. Make sure it's a subnet under the virtual network in the cluster configuration.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAvailabilityZone': azureAvailabilityZone,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAvailabilityZone: pulumi.decodeInput(
        map['azureAvailabilityZone'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
