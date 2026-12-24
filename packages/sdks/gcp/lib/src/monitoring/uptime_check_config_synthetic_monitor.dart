// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_check_config_synthetic_monitor_cloud_function_v2.dart';

class const UptimeCheckConfigSyntheticMonitor({
  /// Target a Synthetic Monitor GCFv2 Instance
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedSyntheticMonitorCloudFunctionV2"&gt;&lt;/a&gt;The `cloudFunctionV2` block supports:
  required final pulumi.Input<UptimeCheckConfigSyntheticMonitorCloudFunctionV2>
  cloudFunctionV2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunctionV2':
          pulumi.Input.mapInputValue<
            UptimeCheckConfigSyntheticMonitorCloudFunctionV2,
            Map<String, dynamic>
          >(cloudFunctionV2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFunctionV2: pulumi.decodeObjectInput(
        map['cloudFunctionV2'],
        UptimeCheckConfigSyntheticMonitorCloudFunctionV2.fromMap,
      ),
    );
  }
}
