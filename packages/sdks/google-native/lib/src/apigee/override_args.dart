// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_trace_sampling_config.dart';

/// {@template pulumi_apigee_v1_override_args_doc}
/// The set of arguments for Override.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_override_args_doc}
class const OverrideArgs({
  /// ID of the API proxy that will have its trace configuration overridden.
  final pulumi.Input<String?>? apiProxy,
  required final pulumi.Input<String> environmentId,

  /// ID of the trace configuration override specified as a system-generated UUID.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Trace configuration to override.
  final pulumi.Input<GoogleCloudApigeeV1TraceSamplingConfig?>? samplingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProxy': ?apiProxy,
      'environmentId': environmentId,
      'name': ?name,
      'organizationId': organizationId,
      'samplingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1TraceSamplingConfig,
            Map<String, dynamic>
          >(samplingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProxy: pulumi.decodeOptionalInput(
        map['apiProxy'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      samplingConfig: pulumi.decodeOptionalObjectInput(
        map['samplingConfig'],
        GoogleCloudApigeeV1TraceSamplingConfig.fromMap,
      ),
    );
  }
}
