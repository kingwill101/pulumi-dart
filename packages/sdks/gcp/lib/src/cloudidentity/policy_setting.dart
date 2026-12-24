// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicySetting({
  /// The type of the Setting.
  required final pulumi.Input<String> type,

  /// The value of the Setting as JSON string.
  required final pulumi.Input<String> valueJson,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'valueJson': valueJson};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      valueJson: pulumi.decodeInput(map['valueJson'], pulumi.decodeString),
    );
  }
}
