// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DefaultScaleSettingsResponse({
  /// Expected value is 'Default'.
  required final pulumi.Input<String> scaleType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scaleType': scaleType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleType: pulumi.decodeInput(map['scaleType'], pulumi.decodeString),
    );
  }
}
