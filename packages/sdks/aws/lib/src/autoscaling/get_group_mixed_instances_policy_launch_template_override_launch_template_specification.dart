// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification({
  /// ID of the launch template.
  required final pulumi.Input<String> launchTemplateId,

  /// Name of the launch template.
  required final pulumi.Input<String> launchTemplateName,

  /// Template version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateId': launchTemplateId,
      'launchTemplateName': launchTemplateName,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateId: pulumi.decodeInput(
        map['launchTemplateId'],
        pulumi.decodeString,
      ),
      launchTemplateName: pulumi.decodeInput(
        map['launchTemplateName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
