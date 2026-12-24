// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_config_source_response.dart';

/// Identifies the event that kicked off the build.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaInvocationResponse({
  required final pulumi.Input<
    GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSourceResponse
  >
  configSource,
  required final pulumi.Input<Map<String, String>> environment,
  required final pulumi.Input<Map<String, String>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSource':
          pulumi.Input.mapInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSourceResponse,
            Map<String, dynamic>
          >(configSource, (value) => value.toMap()),
      'environment': environment,
      'parameters': parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configSource: pulumi.decodeObjectInput(
        map['configSource'],
        GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSourceResponse.fromMap,
      ),
      environment: pulumi.decodeInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
