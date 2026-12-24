// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_function_v2_target_response.dart';

/// Describes a Synthetic Monitor to be invoked by Uptime.
class const SyntheticMonitorTargetResponse({
  /// Target a Synthetic Monitor GCFv2 instance.
  required final pulumi.Input<CloudFunctionV2TargetResponse> cloudFunctionV2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudFunctionV2':
          pulumi.Input.mapInputValue<
            CloudFunctionV2TargetResponse,
            Map<String, dynamic>
          >(cloudFunctionV2, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudFunctionV2: pulumi.decodeObjectInput(
        map['cloudFunctionV2'],
        CloudFunctionV2TargetResponse.fromMap,
      ),
    );
  }
}
