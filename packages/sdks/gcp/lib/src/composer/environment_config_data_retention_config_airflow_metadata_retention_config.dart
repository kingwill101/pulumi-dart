// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig({
  /// How many days data should be retained for. This field is supported for Cloud Composer environments in composer 3 and newer.
  final pulumi.Input<int?>? retentionDays,

  /// Whether database retention is enabled or not. This field is supported for Cloud Composer environments in composer 3 and newer.
  final pulumi.Input<String?>? retentionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionDays': ?retentionDays,
      'retentionMode': ?retentionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      retentionMode: pulumi.decodeOptionalInput(
        map['retentionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
