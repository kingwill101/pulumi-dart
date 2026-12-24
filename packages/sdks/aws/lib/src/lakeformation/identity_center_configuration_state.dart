// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IdentityCenterConfiguration resources.
class const IdentityCenterConfigurationState({
  /// ARN of the Lake Formation applicated integrated with IAM Identity Center.
  final pulumi.Input<String?>? applicationArn,

  /// Identifier for the Data Catalog.
  /// By default, the account ID.
  final pulumi.Input<String?>? catalogId,

  /// ARN of the IAM Identity Center Instance to associate.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? instanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Resource Access Manager (RAM) resource share.
  final pulumi.Input<String?>? resourceShare,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'catalogId': ?catalogId,
      'instanceArn': ?instanceArn,
      'region': ?region,
      'resourceShare': ?resourceShare,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptionalInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShare: pulumi.decodeOptionalInput(
        map['resourceShare'],
        pulumi.decodeString,
      ),
    );
  }
}
