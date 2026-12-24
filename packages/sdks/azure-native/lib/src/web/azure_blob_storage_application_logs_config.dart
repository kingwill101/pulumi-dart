// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_level.dart';

/// Application logs azure blob storage configuration.
class const AzureBlobStorageApplicationLogsConfig({
  /// Log level.
  final pulumi.Input<LogLevel?>? level,

  /// Retention in days.
  /// Remove blobs older than X days.
  /// 0 or lower means no retention.
  final pulumi.Input<int?>? retentionInDays,

  /// SAS url to a azure blob container with read/write/list/delete permissions.
  final pulumi.Input<String?>? sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': ?pulumi.Input.mapOptionalInputValue<LogLevel, String>(
        level,
        (value) => value.wireValue,
      ),
      'retentionInDays': ?retentionInDays,
      'sasUrl': ?sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeEnumOptionalInput(map['level'], LogLevel.fromValue),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sasUrl: pulumi.decodeOptionalInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
