// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cache configurations.
class const CacheConfigurationResponse({
  /// Max storage usage in megabytes.
  final pulumi.Input<int?>? maxStorageUsage,

  /// Retention period in minutes.
  final pulumi.Input<int?>? retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxStorageUsage': ?maxStorageUsage,
      'retentionPeriod': ?retentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxStorageUsage: pulumi.decodeOptionalInput(
        map['maxStorageUsage'],
        pulumi.decodeInt,
      ),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
    );
  }
}
