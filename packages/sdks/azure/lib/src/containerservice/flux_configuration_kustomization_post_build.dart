// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flux_configuration_kustomization_post_build_substitute_from.dart';

class const FluxConfigurationKustomizationPostBuild({
  /// Specifies the key/value pairs holding the variables to be substituted in this Kustomization.
  final pulumi.Input<Map<String, String>?>? substitute,

  /// A `substituteFrom` block as defined below.
  final pulumi.Input<
    List<FluxConfigurationKustomizationPostBuildSubstituteFrom>?
  >?
  substituteFroms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'substitute': ?substitute,
      'substituteFroms':
          ?pulumi.Input.mapOptionalInputValue<
            List<FluxConfigurationKustomizationPostBuildSubstituteFrom>,
            List<Map<String, dynamic>>
          >(
            substituteFroms,
            (value) =>
                pulumi.Input.encodeList<
                  FluxConfigurationKustomizationPostBuildSubstituteFrom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      substitute: pulumi.decodeOptionalInput(
        map['substitute'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      substituteFroms: pulumi.decodeOptionalInput(
        map['substituteFroms'],
        (value) => pulumi.decodeObjectList(
          value,
          FluxConfigurationKustomizationPostBuildSubstituteFrom.fromMap,
        ),
      ),
    );
  }
}
