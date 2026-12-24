// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1_slsa_provenance_zero_two_slsa_config_source.dart';

/// Identifies the event that kicked off the build.
class const GrafeasV1SlsaProvenanceZeroTwoSlsaInvocation({
  final pulumi.Input<GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSource?>?
  configSource,
  final pulumi.Input<Map<String, String>?>? environment,
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSource':
          ?pulumi.Input.mapOptionalInputValue<
            GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSource,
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
        GrafeasV1SlsaProvenanceZeroTwoSlsaConfigSource.fromMap,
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
