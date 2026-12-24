// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcareapis_get_iot_connector_fhir_destination_args_doc}
/// Arguments for getIotConnectorFhirDestination.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_get_iot_connector_fhir_destination_args_doc}
class const GetIotConnectorFhirDestinationArgs({
  /// The name of IoT Connector FHIR destination resource.
  required final pulumi.Input<String> fhirDestinationName,

  /// The name of IoT Connector resource.
  required final pulumi.Input<String> iotConnectorName,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirDestinationName': fhirDestinationName,
      'iotConnectorName': iotConnectorName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirDestinationName: pulumi.decodeInput(
        map['fhirDestinationName'],
        pulumi.decodeString,
      ),
      iotConnectorName: pulumi.decodeInput(
        map['iotConnectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
