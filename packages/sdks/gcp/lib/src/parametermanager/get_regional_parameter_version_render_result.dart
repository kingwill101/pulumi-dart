// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegionalParameterVersionRender.
class const GetRegionalParameterVersionRenderResult({
  /// The current state of the Regional Parameter Version.
  final bool? disabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The resource name of the RegionalParameterVersion. Format:
  /// `projects/{{project}}/locations/{{location}}/parameters/{{parameter_id}}/versions/{{parameter_version_id}}`
  final String? name,
  final String? parameter,

  /// The Parameter data.
  final String? parameterData,
  final String? parameterVersionId,
  final String? project,

  /// The Rendered Parameter Data specifies that if you use `__REF__()` to reference a secret and the format is JSON or YAML, the placeholder `__REF__()` will be replaced with the actual secret value. However, if the format is UNFORMATTED, it will stay the same as the original `parameterData`.
  final String? renderedParameterData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'parameter': ?parameter,
      'parameterData': ?parameterData,
      'parameterVersionId': ?parameterVersionId,
      'project': ?project,
      'renderedParameterData': ?renderedParameterData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameter: pulumi.decodeOptional(map['parameter'], pulumi.decodeString),
      parameterData: pulumi.decodeOptional(
        map['parameterData'],
        pulumi.decodeString,
      ),
      parameterVersionId: pulumi.decodeOptional(
        map['parameterVersionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      renderedParameterData: pulumi.decodeOptional(
        map['renderedParameterData'],
        pulumi.decodeString,
      ),
    );
  }
}
