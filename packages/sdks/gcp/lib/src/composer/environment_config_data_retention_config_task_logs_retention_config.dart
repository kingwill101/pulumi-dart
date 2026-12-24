// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentConfigDataRetentionConfigTaskLogsRetentionConfig({
  /// Whether logs in cloud logging only is enabled or not. This field is supported for Cloud Composer environments in versions composer-2.0.32-airflow-2.1.4 and newer but not in composer-3*
  final pulumi.Input<String?>? storageMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageMode': ?storageMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageMode: pulumi.decodeOptionalInput(
        map['storageMode'],
        pulumi.decodeString,
      ),
    );
  }
}
