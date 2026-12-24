// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fhir_output_response.dart';

/// Details about the work the de-identify operation performed.
class const DeidentifyOperationMetadataResponse({
  /// Details about the FHIR store to write the output to.
  required final pulumi.Input<FhirOutputResponse> fhirOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirOutput':
          pulumi.Input.mapInputValue<FhirOutputResponse, Map<String, dynamic>>(
            fhirOutput,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirOutput: pulumi.decodeObjectInput(
        map['fhirOutput'],
        FhirOutputResponse.fromMap,
      ),
    );
  }
}
