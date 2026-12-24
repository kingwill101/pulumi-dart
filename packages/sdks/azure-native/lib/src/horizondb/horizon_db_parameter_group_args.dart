// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'horizon_db_parameter_group_properties.dart';

/// {@template pulumi_horizondb_horizon_db_parameter_group_args_doc}
/// The set of arguments for HorizonDbParameterGroup.
/// {@endtemplate}
/// {@macro pulumi_horizondb_horizon_db_parameter_group_args_doc}
class const HorizonDbParameterGroupArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the HorizonDB parameter group.
  final pulumi.Input<String?>? parameterGroupName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<HorizonDbParameterGroupProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'parameterGroupName': ?parameterGroupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            HorizonDbParameterGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeOptionalInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        HorizonDbParameterGroupProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
