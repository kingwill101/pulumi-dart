// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEnvironmentConfigDataRetentionConfigAirflowMetadataRetentionConfig({
  /// How many days data should be retained for. This field is supported for Cloud Composer environments in composer 3 and newer.
  required final pulumi.Input<int> retentionDays,

  /// Whether database retention is enabled or not. This field is supported for Cloud Composer environments in composer 3 and newer.
  required final pulumi.Input<String> retentionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionDays': retentionDays,
      'retentionMode': retentionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionDays: pulumi.decodeInput(map['retentionDays'], pulumi.decodeInt),
      retentionMode: pulumi.decodeInput(
        map['retentionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
