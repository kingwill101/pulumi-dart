// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicIngestionDataSourceSettingsPlatformLogsSettings({
  /// The minimum severity level of Platform Logs that will be written. If unspecified,
  /// no Platform Logs will be written.
  /// Default value is `SEVERITY_UNSPECIFIED`.
  /// Possible values are: `SEVERITY_UNSPECIFIED`, `DISABLED`, `DEBUG`, `INFO`, `WARNING`, `ERROR`.
  final pulumi.Input<String?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'severity': ?severity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
    );
  }
}
