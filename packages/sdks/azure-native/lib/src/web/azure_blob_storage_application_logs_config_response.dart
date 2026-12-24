// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application logs azure blob storage configuration.
class const AzureBlobStorageApplicationLogsConfigResponse({
  /// Log level.
  final pulumi.Input<String?>? level,

  /// Retention in days.
  /// Remove blobs older than X days.
  /// 0 or lower means no retention.
  final pulumi.Input<int?>? retentionInDays,

  /// SAS url to a azure blob container with read/write/list/delete permissions.
  final pulumi.Input<String?>? sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': ?level,
      'retentionInDays': ?retentionInDays,
      'sasUrl': ?sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sasUrl: pulumi.decodeOptionalInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
