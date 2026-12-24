// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_group_profile_response.dart';
import 'subnet_response.dart';

/// Details of the ContainerGroupProperties.
class const ContainerGroupPropertiesResponse({
  /// Specifies container group profile of standby container groups.
  required final pulumi.Input<ContainerGroupProfileResponse>
  containerGroupProfile,

  /// Specifies subnet Ids for container group.
  final pulumi.Input<List<SubnetResponse>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupProfile':
          pulumi.Input.mapInputValue<
            ContainerGroupProfileResponse,
            Map<String, dynamic>
          >(containerGroupProfile, (value) => value.toMap()),
      'subnetIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetResponse>,
            List<Map<String, dynamic>>
          >(
            subnetIds,
            (value) =>
                pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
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
        ContainerGroupProfileResponse.fromMap,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
    );
  }
}
