// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Template artifact profile.
class const ArmTemplateArtifactProfileResponse({
  /// Template name.
  final pulumi.Input<String?>? templateName,

  /// Template version.
  final pulumi.Input<String?>? templateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'templateName': ?templateName,
      'templateVersion': ?templateVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      templateVersion: pulumi.decodeOptionalInput(
        map['templateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
