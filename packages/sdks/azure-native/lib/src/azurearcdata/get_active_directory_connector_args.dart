// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_active_directory_connector_args_doc}
/// Arguments for getActiveDirectoryConnector.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_active_directory_connector_args_doc}
class const GetActiveDirectoryConnectorArgs({
  /// The name of the Active Directory connector instance
  required final pulumi.Input<String> activeDirectoryConnectorName,

  /// The name of the data controller
  required final pulumi.Input<String> dataControllerName,

  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryConnectorName': activeDirectoryConnectorName,
      'dataControllerName': dataControllerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryConnectorName: pulumi.decodeInput(
        map['activeDirectoryConnectorName'],
        pulumi.decodeString,
      ),
      dataControllerName: pulumi.decodeInput(
        map['dataControllerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
