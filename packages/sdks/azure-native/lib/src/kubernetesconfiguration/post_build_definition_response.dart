// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'substitute_from_definition_response.dart';

/// The postBuild definitions defining variable substitutions for this Kustomization after kustomize build.
class const PostBuildDefinitionResponse({
  /// Key/value pairs holding the variables to be substituted in this Kustomization.
  final pulumi.Input<Map<String, String>?>? substitute,

  /// Array of ConfigMaps/Secrets from which the variables are substituted for this Kustomization.
  final pulumi.Input<List<SubstituteFromDefinitionResponse>?>? substituteFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'substitute': ?substitute,
      'substituteFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubstituteFromDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            substituteFrom,
            (value) =>
                pulumi.Input.encodeList<
                  SubstituteFromDefinitionResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          SubstituteFromDefinitionResponse.fromMap,
        ),
      ),
    );
  }
}
