// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_configuration_properties.dart';

/// {@template pulumi_operationsmanagement_management_configuration_args_doc}
/// The set of arguments for ManagementConfiguration.
/// {@endtemplate}
/// {@macro pulumi_operationsmanagement_management_configuration_args_doc}
class const ManagementConfigurationArgs({
  /// Resource location
  final pulumi.Input<String?>? location,

  /// User Management Configuration Name.
  final pulumi.Input<String?>? managementConfigurationName,

  /// Properties for ManagementConfiguration object supported by the OperationsManagement resource provider.
  final pulumi.Input<ManagementConfigurationProperties?>? properties,

  /// The name of the resource group to get. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managementConfigurationName': ?managementConfigurationName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementConfigurationName: pulumi.decodeOptionalInput(
        map['managementConfigurationName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagementConfigurationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
