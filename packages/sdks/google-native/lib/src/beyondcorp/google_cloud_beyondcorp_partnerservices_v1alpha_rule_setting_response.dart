// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message to capture settings for a BrowserDlpRule
class const GoogleCloudBeyondcorpPartnerservicesV1alphaRuleSettingResponse({
  /// Immutable. The type of the Setting. .
  required final pulumi.Input<String> type,

  /// The value of the Setting.
  required final pulumi.Input<Map<String, String>> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(
        map['value'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
