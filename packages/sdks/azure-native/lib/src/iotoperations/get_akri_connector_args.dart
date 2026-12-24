// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperations_get_akri_connector_args_doc}
/// Arguments for getAkriConnector.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_get_akri_connector_args_doc}
class const GetAkriConnectorArgs({
  /// Name of AkriConnectorTemplate resource.
  required final pulumi.Input<String> akriConnectorTemplateName,

  /// Name of AkriConnector resource.
  required final pulumi.Input<String> connectorName,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'akriConnectorTemplateName': akriConnectorTemplateName,
      'connectorName': connectorName,
      'instanceName': instanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      akriConnectorTemplateName: pulumi.decodeInput(
        map['akriConnectorTemplateName'],
        pulumi.decodeString,
      ),
      connectorName: pulumi.decodeInput(
        map['connectorName'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
