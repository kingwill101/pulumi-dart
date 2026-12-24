// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_subnet_id.dart';
import 'ngroup_cgproperty_container.dart';
import 'ngroup_cgproperty_volume.dart';

/// Container Group properties which can be set while creating or updating the NGroups.
class const NGroupContainerGroupProperties({
  /// Contains information about Container which can be set while creating or updating the NGroups.
  final pulumi.Input<List<NGroupCGPropertyContainer>?>? containers,

  /// Contains information about Virtual Network Subnet ARM Resource
  final pulumi.Input<List<ContainerGroupSubnetId>?>? subnetIds,

  /// Contains information about the volumes that can be mounted by Containers in the Container Groups.
  final pulumi.Input<List<NGroupCGPropertyVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<NGroupCGPropertyContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  NGroupCGPropertyContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerGroupSubnetId>,
            List<Map<String, dynamic>>
          >(
            subnetIds,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerGroupSubnetId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NGroupCGPropertyVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  NGroupCGPropertyVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, NGroupCGPropertyContainer.fromMap),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerGroupSubnetId.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, NGroupCGPropertyVolume.fromMap),
      ),
    );
  }
}
