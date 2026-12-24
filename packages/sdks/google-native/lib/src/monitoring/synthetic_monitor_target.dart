// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_function_v2_target.dart';

/// Describes a Synthetic Monitor to be invoked by Uptime.
class const SyntheticMonitorTarget({
  /// Target a Synthetic Monitor GCFv2 instance.
  final pulumi.Input<CloudFunctionV2Target?>? cloudFunctionV2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunctionV2':
          ?pulumi.Input.mapOptionalInputValue<
            CloudFunctionV2Target,
            Map<String, dynamic>
          >(cloudFunctionV2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFunctionV2: pulumi.decodeOptionalObjectInput(
        map['cloudFunctionV2'],
        CloudFunctionV2Target.fromMap,
      ),
    );
  }
}
