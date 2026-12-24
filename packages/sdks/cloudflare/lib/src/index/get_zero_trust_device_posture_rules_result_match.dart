// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDevicePostureRulesResultMatch({
  /// Available values: "windows", "mac", "linux", "android", "ios", "chromeos".
  required final pulumi.Input<String> platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'platform': platform};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      platform: pulumi.decodeInput(map['platform'], pulumi.decodeString),
    );
  }
}
