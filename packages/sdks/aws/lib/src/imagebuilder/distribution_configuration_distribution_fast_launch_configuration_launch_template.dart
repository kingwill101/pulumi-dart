// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate({
  /// The ID of the launch template to use for faster launching for a Windows AMI.
  final pulumi.Input<String?>? launchTemplateId,

  /// The name of the launch template to use for faster launching for a Windows AMI.
  final pulumi.Input<String?>? launchTemplateName,

  /// The version of the launch template to use for faster launching for a Windows AMI.
  final pulumi.Input<String?>? launchTemplateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateId': ?launchTemplateId,
      'launchTemplateName': ?launchTemplateName,
      'launchTemplateVersion': ?launchTemplateVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateId: pulumi.decodeOptionalInput(
        map['launchTemplateId'],
        pulumi.decodeString,
      ),
      launchTemplateName: pulumi.decodeOptionalInput(
        map['launchTemplateName'],
        pulumi.decodeString,
      ),
      launchTemplateVersion: pulumi.decodeOptionalInput(
        map['launchTemplateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
