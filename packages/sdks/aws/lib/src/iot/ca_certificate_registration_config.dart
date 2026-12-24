// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CaCertificateRegistrationConfig({
  /// The ARN of the role.
  final pulumi.Input<String?>? roleArn,

  /// The template body.
  final pulumi.Input<String?>? templateBody,

  /// The name of the provisioning template.
  final pulumi.Input<String?>? templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleArn': ?roleArn,
      'templateBody': ?templateBody,
      'templateName': ?templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      templateBody: pulumi.decodeOptionalInput(
        map['templateBody'],
        pulumi.decodeString,
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
