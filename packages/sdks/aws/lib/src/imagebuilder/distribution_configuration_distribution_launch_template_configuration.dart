// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionLaunchTemplateConfiguration({
  /// The account ID that this configuration applies to.
  final pulumi.Input<String?>? accountId,

  /// Indicates whether to set the specified Amazon EC2 launch template as the default launch template. Defaults to `true`.
  final pulumi.Input<bool?>? default_,

  /// The ID of the Amazon EC2 launch template to use.
  required final pulumi.Input<String> launchTemplateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'default': ?default_,
      'launchTemplateId': launchTemplateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      launchTemplateId: pulumi.decodeInput(
        map['launchTemplateId'],
        pulumi.decodeString,
      ),
    );
  }
}
