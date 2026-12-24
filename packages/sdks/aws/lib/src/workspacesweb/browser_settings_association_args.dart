// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspacesweb_browser_settings_association_browser_settings_association_args_doc}
/// The set of arguments for BrowserSettingsAssociation.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_browser_settings_association_browser_settings_association_args_doc}
class const BrowserSettingsAssociationArgs({
  /// ARN of the browser settings to associate with the portal. Forces replacement if changed.
  required final pulumi.Input<String> browserSettingsArn,

  /// ARN of the portal to associate with the browser settings. Forces replacement if changed.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> portalArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'browserSettingsArn': browserSettingsArn,
      'portalArn': portalArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      browserSettingsArn: pulumi.decodeInput(
        map['browserSettingsArn'],
        pulumi.decodeString,
      ),
      portalArn: pulumi.decodeInput(map['portalArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
