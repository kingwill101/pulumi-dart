// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityProfileWildfireAnalysisProfileWildfireInlineMlSettingInlineMlConfig({
  /// The action to take for a file type.
  /// Possible values are: `DISABLE`, `ALERT`, `ENABLE`.
  required final pulumi.Input<String> action,

  /// The file type to match. For allowed values, see [API docs](https://docs.cloud.google.com/firewall/docs/reference/network-security/rest/v1beta1/organizations.locations.securityProfiles#inlinemlfiletype)
  required final pulumi.Input<String> fileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'fileType': fileType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      fileType: pulumi.decodeInput(map['fileType'], pulumi.decodeString),
    );
  }
}
