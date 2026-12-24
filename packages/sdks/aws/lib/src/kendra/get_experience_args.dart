// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kendra_get_experience_get_experience_args_doc}
/// Arguments for getExperience.
/// {@endtemplate}
/// {@macro pulumi_kendra_get_experience_get_experience_args_doc}
class const GetExperienceArgs({
  /// Identifier of the Experience.
  required final pulumi.Input<String> experienceId,

  /// Identifier of the index that contains the Experience.
  required final pulumi.Input<String> indexId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'experienceId': experienceId,
      'indexId': indexId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      experienceId: pulumi.decodeInput(
        map['experienceId'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeInput(map['indexId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
