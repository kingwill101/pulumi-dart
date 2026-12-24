// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ecr_get_repository_creation_template_get_repository_creation_template_args_doc}
/// Arguments for getRepositoryCreationTemplate.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_repository_creation_template_get_repository_creation_template_args_doc}
class const GetRepositoryCreationTemplateArgs({
  /// The repository name prefix that the template matches against.
  required final pulumi.Input<String> prefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to any created repositories.
  final pulumi.Input<Map<String, String>?>? resourceTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefix': prefix,
      'region': ?region,
      'resourceTags': ?resourceTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
