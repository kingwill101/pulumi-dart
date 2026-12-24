// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ExtensionAssociation resources.
class const ExtensionAssociationState({
  /// ARN of the AppConfig Extension Association.
  final pulumi.Input<String?>? arn,

  /// ARN of the extension defined in the association.
  final pulumi.Input<String?>? extensionArn,

  /// Version number for the extension defined in the association.
  final pulumi.Input<int?>? extensionVersion,

  /// Parameter names and values defined for the association.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the application, configuration profile, or environment to associate with the extension.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'extensionArn': ?extensionArn,
      'extensionVersion': ?extensionVersion,
      'parameters': ?parameters,
      'region': ?region,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      extensionArn: pulumi.decodeOptionalInput(
        map['extensionArn'],
        pulumi.decodeString,
      ),
      extensionVersion: pulumi.decodeOptionalInput(
        map['extensionVersion'],
        pulumi.decodeInt,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
