// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_medtech_service_fhir_destination_medtech_service_fhir_destination_args_doc}
/// The set of arguments for MedtechServiceFhirDestination.
/// {@endtemplate}
/// {@macro pulumi_healthcare_medtech_service_fhir_destination_medtech_service_fhir_destination_args_doc}
class const MedtechServiceFhirDestinationArgs({
  /// Specifies the destination Fhir mappings of the Med Tech Service Fhir Destination.
  required final pulumi.Input<String> destinationFhirMappingJson,

  /// Specifies the destination fhir service id of the Med Tech Service Fhir Destination.
  required final pulumi.Input<String> destinationFhirServiceId,

  /// Specifies the destination identity resolution type where the Healthcare Med Tech Service Fhir Destination should be created. Possible values are `Create`, `Lookup`.
  required final pulumi.Input<String> destinationIdentityResolutionType,

  /// Specifies the Azure Region where the Healthcare Med Tech Service Fhir Destination should be created. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Healthcare Med Tech Service where the Healthcare Med Tech Service Fhir Destination should exist. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  required final pulumi.Input<String> medtechServiceId,

  /// Specifies the name of the Healthcare Med Tech Service Fhir Destination. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFhirMappingJson': destinationFhirMappingJson,
      'destinationFhirServiceId': destinationFhirServiceId,
      'destinationIdentityResolutionType': destinationIdentityResolutionType,
      'location': ?location,
      'medtechServiceId': medtechServiceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFhirMappingJson: pulumi.decodeInput(
        map['destinationFhirMappingJson'],
        pulumi.decodeString,
      ),
      destinationFhirServiceId: pulumi.decodeInput(
        map['destinationFhirServiceId'],
        pulumi.decodeString,
      ),
      destinationIdentityResolutionType: pulumi.decodeInput(
        map['destinationIdentityResolutionType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      medtechServiceId: pulumi.decodeInput(
        map['medtechServiceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
