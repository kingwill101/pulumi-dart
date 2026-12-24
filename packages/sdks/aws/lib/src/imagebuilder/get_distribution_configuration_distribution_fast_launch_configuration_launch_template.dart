// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate({
  /// ID of the Amazon EC2 launch template.
  required final pulumi.Input<String> launchTemplateId,

  /// The name of the launch template to use for faster launching for a Windows AMI.
  required final pulumi.Input<String> launchTemplateName,

  /// The version of the launch template to use for faster launching for a Windows AMI.
  required final pulumi.Input<String> launchTemplateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateId': launchTemplateId,
      'launchTemplateName': launchTemplateName,
      'launchTemplateVersion': launchTemplateVersion,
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
      launchTemplateVersion: pulumi.decodeInput(
        map['launchTemplateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
