// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for Cloud Armor.
class const SecurityPolicyCloudArmorConfigResponse({
  /// If set to true, enables Cloud Armor Machine Learning.
  required final pulumi.Input<bool> enableMl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableMl': enableMl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMl: pulumi.decodeInput(map['enableMl'], pulumi.decodeBool),
    );
  }
}
