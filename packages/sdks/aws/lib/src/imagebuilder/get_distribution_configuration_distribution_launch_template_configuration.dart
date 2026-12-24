// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionConfigurationDistributionLaunchTemplateConfiguration({
  /// The account ID that this configuration applies to.
  required final pulumi.Input<String> accountId,

  /// Whether the specified Amazon EC2 launch template is set as the default launch template.
  required final pulumi.Input<bool> default_,

  /// ID of the Amazon EC2 launch template.
  required final pulumi.Input<String> launchTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'default': default_,
      'launchTemplateId': launchTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      launchTemplateId: pulumi.decodeInput(
        map['launchTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
