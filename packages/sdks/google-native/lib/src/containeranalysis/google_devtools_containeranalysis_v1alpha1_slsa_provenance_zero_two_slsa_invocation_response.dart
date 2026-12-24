// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_config_source_response.dart';

/// Identifies the event that kicked off the build.
class const GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocationResponse({
  /// Describes where the config file that kicked off the build came from.
  required final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSourceResponse
  >
  configSource,

  /// Any other builder-controlled inputs necessary for correctly evaluating the build.
  required final pulumi.Input<Map<String, String>> environment,

  /// Collection of all external inputs that influenced the build on top of invocation.configSource.
  required final pulumi.Input<Map<String, String>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSource':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSourceResponse,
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
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSourceResponse
            .fromMap,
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
