// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_profile.dart';
import 'subnet.dart';

/// Details of the ContainerGroupProperties.
class const ContainerGroupProperties({
  /// Specifies container group profile of standby container groups.
  required final pulumi.Input<ContainerGroupProfile> containerGroupProfile,

  /// Specifies subnet Ids for container group.
  final pulumi.Input<List<Subnet>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupProfile':
          pulumi.Input.mapInputValue<
            ContainerGroupProfile,
            Map<String, dynamic>
          >(containerGroupProfile, (value) => value.toMap()),
      'subnetIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subnet>,
            List<Map<String, dynamic>>
          >(
            subnetIds,
            (value) => pulumi.Input.encodeList<Subnet, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerGroupProfile: pulumi.decodeObjectInput(
        map['containerGroupProfile'],
        ContainerGroupProfile.fromMap,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeObjectList(value, Subnet.fromMap),
      ),
    );
  }
}
