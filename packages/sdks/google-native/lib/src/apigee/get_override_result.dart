// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_trace_sampling_config_response.dart';

/// Result data returned by getOverride.
class const GetOverrideResult({
  /// ID of the API proxy that will have its trace configuration overridden.
  final String? apiProxy,

  /// ID of the trace configuration override specified as a system-generated UUID.
  final String? name,

  /// Trace configuration to override.
  final GoogleCloudApigeeV1TraceSamplingConfigResponse? samplingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProxy': ?apiProxy,
      'name': ?name,
      'samplingConfig': ?samplingConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProxy: pulumi.decodeOptional(map['apiProxy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      samplingConfig: pulumi.decodeNullableObject(
        map['samplingConfig'],
        GoogleCloudApigeeV1TraceSamplingConfigResponse.fromMap,
      ),
    );
  }
}
