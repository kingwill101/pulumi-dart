// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'substitute_from_definition.dart';

/// The postBuild definitions defining variable substitutions for this Kustomization after kustomize build.
class const PostBuildDefinition({
  /// Key/value pairs holding the variables to be substituted in this Kustomization.
  final pulumi.Input<Map<String, String>?>? substitute,

  /// Array of ConfigMaps/Secrets from which the variables are substituted for this Kustomization.
  final pulumi.Input<List<SubstituteFromDefinition>?>? substituteFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'substitute': ?substitute,
      'substituteFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubstituteFromDefinition>,
            List<Map<String, dynamic>>
          >(
            substituteFrom,
            (value) =>
                pulumi.Input.encodeList<
                  SubstituteFromDefinition,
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
      substituteFrom: pulumi.decodeOptionalInput(
        map['substituteFrom'],
        (value) =>
            pulumi.decodeObjectList(value, SubstituteFromDefinition.fromMap),
      ),
    );
  }
}
