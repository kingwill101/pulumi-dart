// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MedtechServiceFhirDestination resources.
class const MedtechServiceFhirDestinationState({
  /// Specifies the destination Fhir mappings of the Med Tech Service Fhir Destination.
  final pulumi.Input<String?>? destinationFhirMappingJson,

  /// Specifies the destination fhir service id of the Med Tech Service Fhir Destination.
  final pulumi.Input<String?>? destinationFhirServiceId,

  /// Specifies the destination identity resolution type where the Healthcare Med Tech Service Fhir Destination should be created. Possible values are `Create`, `Lookup`.
  final pulumi.Input<String?>? destinationIdentityResolutionType,

  /// Specifies the Azure Region where the Healthcare Med Tech Service Fhir Destination should be created. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Healthcare Med Tech Service where the Healthcare Med Tech Service Fhir Destination should exist. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  final pulumi.Input<String?>? medtechServiceId,

  /// Specifies the name of the Healthcare Med Tech Service Fhir Destination. Changing this forces a new Healthcare Med Tech Service Fhir Destination to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFhirMappingJson': ?destinationFhirMappingJson,
      'destinationFhirServiceId': ?destinationFhirServiceId,
      'destinationIdentityResolutionType': ?destinationIdentityResolutionType,
      'location': ?location,
      'medtechServiceId': ?medtechServiceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFhirMappingJson: pulumi.decodeOptionalInput(
        map['destinationFhirMappingJson'],
        pulumi.decodeString,
      ),
      destinationFhirServiceId: pulumi.decodeOptionalInput(
        map['destinationFhirServiceId'],
        pulumi.decodeString,
      ),
      destinationIdentityResolutionType: pulumi.decodeOptionalInput(
        map['destinationIdentityResolutionType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      medtechServiceId: pulumi.decodeOptionalInput(
        map['medtechServiceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
