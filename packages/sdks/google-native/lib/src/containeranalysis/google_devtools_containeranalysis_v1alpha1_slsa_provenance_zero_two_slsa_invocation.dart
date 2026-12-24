// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_slsa_provenance_zero_two_slsa_config_source.dart';

/// Identifies the event that kicked off the build.
class const GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaInvocation({
  /// Describes where the config file that kicked off the build came from.
  final pulumi.Input<
    GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSource?
  >?
  configSource,

  /// Any other builder-controlled inputs necessary for correctly evaluating the build.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Collection of all external inputs that influenced the build on top of invocation.configSource.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSource':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSource,
            Map<String, dynamic>
          >(configSource, (value) => value.toMap()),
      'environment': ?environment,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configSource: pulumi.decodeOptionalObjectInput(
        map['configSource'],
        GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaConfigSource
            .fromMap,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
