// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfig_extension_association_extension_association_args_doc}
/// The set of arguments for ExtensionAssociation.
/// {@endtemplate}
/// {@macro pulumi_appconfig_extension_association_extension_association_args_doc}
class const ExtensionAssociationArgs({
  /// ARN of the extension defined in the association.
  required final pulumi.Input<String> extensionArn,

  /// Parameter names and values defined for the association.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the application, configuration profile, or environment to associate with the extension.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionArn': extensionArn,
      'parameters': ?parameters,
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionArn: pulumi.decodeInput(
        map['extensionArn'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
