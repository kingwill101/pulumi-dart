import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppLoggingSettingCloudLoggingSetting({
  /// (Output)
  /// Whether to enable Cloud Logging for the sessions.
  final pulumi.Input<bool?>? enableCloudLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableCloudLogging': ?enableCloudLogging};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCloudLogging: pulumi.decodeOptionalInput(
        map['enableCloudLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
