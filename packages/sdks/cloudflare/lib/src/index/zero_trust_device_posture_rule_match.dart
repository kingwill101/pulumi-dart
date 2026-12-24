import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDevicePostureRuleMatch({
  /// Available values: "windows", "mac", "linux", "android", "ios", "chromeos".
  final pulumi.Input<String?>? platform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'platform': ?platform};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
    );
  }
}
