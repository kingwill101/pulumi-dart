// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_connector_properties.dart';

/// {@template pulumi_azurearcdata_active_directory_connector_args_doc}
/// The set of arguments for ActiveDirectoryConnector.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_active_directory_connector_args_doc}
class const ActiveDirectoryConnectorArgs({
  /// The name of the Active Directory connector instance
  final pulumi.Input<String?>? activeDirectoryConnectorName,

  /// The name of the data controller
  required final pulumi.Input<String> dataControllerName,

  /// null
  required final pulumi.Input<ActiveDirectoryConnectorProperties> properties,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConnectorName': ?activeDirectoryConnectorName,
      'dataControllerName': dataControllerName,
      'properties':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConnectorName: pulumi.decodeOptionalInput(
        map['activeDirectoryConnectorName'],
        pulumi.decodeString,
      ),
      dataControllerName: pulumi.decodeInput(
        map['dataControllerName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ActiveDirectoryConnectorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
