// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_mapping_properties.dart';

/// {@template pulumi_healthcareapis_iot_connector_fhir_destination_args_doc}
/// The set of arguments for IotConnectorFhirDestination.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_iot_connector_fhir_destination_args_doc}
class const IotConnectorFhirDestinationArgs({
  /// The name of IoT Connector FHIR destination resource.
  final pulumi.Input<String?>? fhirDestinationName,

  /// FHIR Mappings
  required final pulumi.Input<IotMappingProperties> fhirMapping,

  /// Fully qualified resource id of the FHIR service to connect to.
  required final pulumi.Input<String> fhirServiceResourceId,

  /// The name of IoT Connector resource.
  required final pulumi.Input<String> iotConnectorName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// Determines how resource identity is resolved on the destination.
  required final pulumi.Input<dynamic> resourceIdentityResolutionType,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirDestinationName': ?fhirDestinationName,
      'fhirMapping':
          pulumi.Input.mapInputValue<
            IotMappingProperties,
            Map<String, dynamic>
          >(fhirMapping, (value) => value.toMap()),
      'fhirServiceResourceId': fhirServiceResourceId,
      'iotConnectorName': iotConnectorName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceIdentityResolutionType': resourceIdentityResolutionType,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirDestinationName: pulumi.decodeOptionalInput(
        map['fhirDestinationName'],
        pulumi.decodeString,
      ),
      fhirMapping: pulumi.decodeObjectInput(
        map['fhirMapping'],
        IotMappingProperties.fromMap,
      ),
      fhirServiceResourceId: pulumi.decodeInput(
        map['fhirServiceResourceId'],
        pulumi.decodeString,
      ),
      iotConnectorName: pulumi.decodeInput(
        map['iotConnectorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceIdentityResolutionType: pulumi.decodeInput(
        map['resourceIdentityResolutionType'],
        (value) => value,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
