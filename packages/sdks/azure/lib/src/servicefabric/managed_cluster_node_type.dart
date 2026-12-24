// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_node_type_vm_secret.dart';

class const ManagedClusterNodeType({
  /// Sets the port range available for applications. Format is `&lt;from_port&gt;-&lt;to_port&gt;`, for example `10000-20000`.
  required final pulumi.Input<String> applicationPortRange,

  /// Specifies a list of key/value pairs used to set capacity tags for this node type.
  final pulumi.Input<Map<String, String>?>? capacities,

  /// The size of the data disk in gigabytes..
  required final pulumi.Input<int> dataDiskSizeGb,

  /// The type of the disk to use for storing data. It can be one of `Premium_LRS`, `Standard_LRS`, or `StandardSSD_LRS`. Defaults to `Standard_LRS`.
  final pulumi.Input<String?>? dataDiskType,

  /// Sets the port range available for the OS. Format is `&lt;from_port&gt;-&lt;to_port&gt;`, for example `10000-20000`. There has to be at least 255 ports available and cannot overlap with `applicationPortRange`..
  required final pulumi.Input<String> ephemeralPortRange,

  /// The ID of the Resource Group.
  final pulumi.Input<String?>? id,

  /// If set the node type can be composed of multiple placement groups.
  final pulumi.Input<bool?>? multiplePlacementGroupsEnabled,

  /// The name which should be used for this node type.
  required final pulumi.Input<String> name,

  /// Specifies a list of placement tags that can be used to indicate where services should run..
  final pulumi.Input<Map<String, String>?>? placementProperties,

  /// If set to true, system services will run on this node type. Only one node type should be marked as primary. Primary node type cannot be deleted or changed once they're created.
  final pulumi.Input<bool?>? primary,

  /// If set to true, only stateless workloads can run on this node type.
  final pulumi.Input<bool?>? stateless,

  /// The offer type of the marketplace image cluster VMs will use.
  required final pulumi.Input<String> vmImageOffer,

  /// The publisher of the marketplace image cluster VMs will use.
  required final pulumi.Input<String> vmImagePublisher,

  /// The SKU of the marketplace image cluster VMs will use.
  required final pulumi.Input<String> vmImageSku,

  /// The version of the marketplace image cluster VMs will use.
  required final pulumi.Input<String> vmImageVersion,

  /// The number of instances this node type will launch.
  required final pulumi.Input<int> vmInstanceCount,

  /// One or more `vmSecrets` blocks as defined below.
  final pulumi.Input<List<ManagedClusterNodeTypeVmSecret>?>? vmSecrets,

  /// The size of the instances in this node type.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPortRange': applicationPortRange,
      'capacities': ?capacities,
      'dataDiskSizeGb': dataDiskSizeGb,
      'dataDiskType': ?dataDiskType,
      'ephemeralPortRange': ephemeralPortRange,
      'id': ?id,
      'multiplePlacementGroupsEnabled': ?multiplePlacementGroupsEnabled,
      'name': name,
      'placementProperties': ?placementProperties,
      'primary': ?primary,
      'stateless': ?stateless,
      'vmImageOffer': vmImageOffer,
      'vmImagePublisher': vmImagePublisher,
      'vmImageSku': vmImageSku,
      'vmImageVersion': vmImageVersion,
      'vmInstanceCount': vmInstanceCount,
      'vmSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterNodeTypeVmSecret>,
            List<Map<String, dynamic>>
          >(
            vmSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterNodeTypeVmSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmSize': vmSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPortRange: pulumi.decodeInput(
        map['applicationPortRange'],
        pulumi.decodeString,
      ),
      capacities: pulumi.decodeOptionalInput(
        map['capacities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      dataDiskSizeGb: pulumi.decodeInput(
        map['dataDiskSizeGb'],
        pulumi.decodeInt,
      ),
      dataDiskType: pulumi.decodeOptionalInput(
        map['dataDiskType'],
        pulumi.decodeString,
      ),
      ephemeralPortRange: pulumi.decodeInput(
        map['ephemeralPortRange'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      multiplePlacementGroupsEnabled: pulumi.decodeOptionalInput(
        map['multiplePlacementGroupsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      placementProperties: pulumi.decodeOptionalInput(
        map['placementProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      stateless: pulumi.decodeOptionalInput(
        map['stateless'],
        pulumi.decodeBool,
      ),
      vmImageOffer: pulumi.decodeInput(
        map['vmImageOffer'],
        pulumi.decodeString,
      ),
      vmImagePublisher: pulumi.decodeInput(
        map['vmImagePublisher'],
        pulumi.decodeString,
      ),
      vmImageSku: pulumi.decodeInput(map['vmImageSku'], pulumi.decodeString),
      vmImageVersion: pulumi.decodeInput(
        map['vmImageVersion'],
        pulumi.decodeString,
      ),
      vmInstanceCount: pulumi.decodeInput(
        map['vmInstanceCount'],
        pulumi.decodeInt,
      ),
      vmSecrets: pulumi.decodeOptionalInput(
        map['vmSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterNodeTypeVmSecret.fromMap,
        ),
      ),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
