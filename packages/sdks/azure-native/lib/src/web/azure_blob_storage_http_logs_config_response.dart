// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Http logs to azure blob storage configuration.
class const AzureBlobStorageHttpLogsConfigResponse({
  /// True if configuration is enabled, false if it is disabled and null if configuration is not set.
  final pulumi.Input<bool?>? enabled,

  /// Retention in days.
  /// Remove blobs older than X days.
  /// 0 or lower means no retention.
  final pulumi.Input<int?>? retentionInDays,

  /// SAS url to a azure blob container with read/write/list/delete permissions.
  final pulumi.Input<String?>? sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'retentionInDays': ?retentionInDays,
      'sasUrl': ?sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      sasUrl: pulumi.decodeOptionalInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
