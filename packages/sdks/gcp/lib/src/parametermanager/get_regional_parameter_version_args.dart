// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_parametermanager_get_regional_parameter_version_get_regional_parameter_version_args_doc}
/// Arguments for getRegionalParameterVersion.
/// {@endtemplate}
/// {@macro pulumi_parametermanager_get_regional_parameter_version_get_regional_parameter_version_args_doc}
class const GetRegionalParameterVersionArgs({
  /// The location of regional parameter.
  final pulumi.Input<String?>? location,

  /// The parameter for obtaining the Regional Parameter Version.
  /// This can be either the reference of the regional parameter as in `projects/{{project}}/locations/{{location}}/parameters/{{parameter_id}}` or only the name of the regional parameter as in `{{parameter_id}}`.
  required final pulumi.Input<String> parameter,

  /// The version of the regional parameter to get.
  required final pulumi.Input<String> parameterVersionId,

  /// The project for retrieving the Regional Parameter Version. If it's not specified,
  /// the provider project will be used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'parameter': parameter,
      'parameterVersionId': parameterVersionId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      parameter: pulumi.decodeInput(map['parameter'], pulumi.decodeString),
      parameterVersionId: pulumi.decodeInput(
        map['parameterVersionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
