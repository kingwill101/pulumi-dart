// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the compute and storage placement settings for the virtual machine.
class const PlacementProfileResponse({
  /// Gets or sets the ARM Id of the cluster resource on which this virtual machine will deploy.
  final pulumi.Input<String?>? clusterId,

  /// Gets or sets the ARM Id of the datastore resource on which the data for the virtual machine will be kept.
  final pulumi.Input<String?>? datastoreId,

  /// Gets or sets the ARM Id of the host resource on which this virtual machine will deploy.
  final pulumi.Input<String?>? hostId,

  /// Gets or sets the ARM Id of the resourcePool resource on which this virtual machine will deploy.
  final pulumi.Input<String?>? resourcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'datastoreId': ?datastoreId,
      'hostId': ?hostId,
      'resourcePoolId': ?resourcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      datastoreId: pulumi.decodeOptionalInput(
        map['datastoreId'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      resourcePoolId: pulumi.decodeOptionalInput(
        map['resourcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
