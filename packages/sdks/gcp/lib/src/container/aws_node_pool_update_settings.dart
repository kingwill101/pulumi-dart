// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_node_pool_update_settings_surge_settings.dart';

class const AwsNodePoolUpdateSettings({
  /// Optional. Settings for surge update.
  final pulumi.Input<AwsNodePoolUpdateSettingsSurgeSettings?>? surgeSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'surgeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AwsNodePoolUpdateSettingsSurgeSettings,
            Map<String, dynamic>
          >(surgeSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      surgeSettings: pulumi.decodeOptionalObjectInput(
        map['surgeSettings'],
        AwsNodePoolUpdateSettingsSurgeSettings.fromMap,
      ),
    );
  }
}
