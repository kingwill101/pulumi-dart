// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fhir_output.dart';

/// Details about the work the de-identify operation performed.
class const DeidentifyOperationMetadata({
  /// Details about the FHIR store to write the output to.
  final pulumi.Input<FhirOutput?>? fhirOutput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fhirOutput':
          ?pulumi.Input.mapOptionalInputValue<FhirOutput, Map<String, dynamic>>(
            fhirOutput,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fhirOutput: pulumi.decodeOptionalObjectInput(
        map['fhirOutput'],
        FhirOutput.fromMap,
      ),
    );
  }
}
