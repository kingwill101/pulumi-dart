// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TemplateAlias resources.
class const TemplateAliasState({
  /// Display name of the template alias.
  final pulumi.Input<String?>? aliasName,

  /// ARN of the template alias.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the template.
  final pulumi.Input<String?>? templateId,

  /// Version number of the template.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? templateVersionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasName': ?aliasName,
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'region': ?region,
      'templateId': ?templateId,
      'templateVersionNumber': ?templateVersionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasName: pulumi.decodeOptionalInput(
        map['aliasName'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      templateVersionNumber: pulumi.decodeOptionalInput(
        map['templateVersionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
