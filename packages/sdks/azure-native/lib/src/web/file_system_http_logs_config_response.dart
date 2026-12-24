// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Http logs to file system configuration.
class const FileSystemHttpLogsConfigResponse({
  /// True if configuration is enabled, false if it is disabled and null if configuration is not set.
  final pulumi.Input<bool?>? enabled,

  /// Retention in days.
  /// Remove files older than X days.
  /// 0 or lower means no retention.
  final pulumi.Input<int?>? retentionInDays,

  /// Maximum size in megabytes that http log files can use.
  /// When reached old log files will be removed to make space for new ones.
  /// Value can range between 25 and 100.
  final pulumi.Input<int?>? retentionInMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'retentionInDays': ?retentionInDays,
      'retentionInMb': ?retentionInMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      retentionInMb: pulumi.decodeOptionalInput(
        map['retentionInMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
