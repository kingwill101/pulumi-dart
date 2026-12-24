// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSourcesDataSourceDataSourceGcpResourceComputeInstanceDataSourceProperty({
  /// The description of the Compute Engine instance.
  required final pulumi.Input<String> description,

  /// The machine type of the instance.
  required final pulumi.Input<String> machineType,

  /// The full resource name of the DataSource, in the format projects/{project}/locations/{location}/backupVaults/{backupVaultId}/dataSources/{dataSourceId}.
  required final pulumi.Input<String> name,

  /// The total number of disks attached to the Instance.
  required final pulumi.Input<String> totalDiskCount,

  /// The sum of all the disk sizes.
  required final pulumi.Input<String> totalDiskSizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'machineType': machineType,
      'name': name,
      'totalDiskCount': totalDiskCount,
      'totalDiskSizeGb': totalDiskSizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      totalDiskCount: pulumi.decodeInput(
        map['totalDiskCount'],
        pulumi.decodeString,
      ),
      totalDiskSizeGb: pulumi.decodeInput(
        map['totalDiskSizeGb'],
        pulumi.decodeString,
      ),
    );
  }
}
