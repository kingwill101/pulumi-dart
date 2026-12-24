// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Score is calculated from of all elements in the data profile. A higher level means the data is more sensitive.
class const GooglePrivacyDlpV2SensitivityScoreResponse({
  /// The sensitivity score applied to the resource.
  required final pulumi.Input<String> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'score': score};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(score: pulumi.decodeInput(map['score'], pulumi.decodeString));
  }
}
