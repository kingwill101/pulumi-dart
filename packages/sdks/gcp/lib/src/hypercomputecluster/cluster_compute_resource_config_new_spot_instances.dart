// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterComputeResourceConfigNewSpotInstances({
  /// Name of the Compute Engine [machine
  /// type](https://cloud.google.com/compute/docs/machine-resource) to use, e.g.
  /// `n2-standard-2`.
  required final pulumi.Input<String> machineType,

  /// (Optional, Beta)
  /// A list of network tags to attach to the VM instances.
  /// A maximum of 64 network tags are allowed.
  final pulumi.Input<List<String>?>? networkTags,

  /// Specifies the termination action of the instance
  /// Possible values:
  /// STOP
  /// DELETE
  final pulumi.Input<String?>? terminationAction,

  /// Name of the zone in which VM instances should run, e.g., `us-central1-a`.
  /// Must be in the same region as the cluster, and must match the zone of any
  /// other resources specified in the cluster.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'machineType': machineType,
      'networkTags': ?networkTags,
      'terminationAction': ?terminationAction,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terminationAction: pulumi.decodeOptionalInput(
        map['terminationAction'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
