// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_trace_sampling_config_sampler.dart';

/// TraceSamplingConfig represents the detail settings of distributed tracing. Only the fields that are defined in the distributed trace configuration can be overridden using the distribute trace configuration override APIs.
class const GoogleCloudApigeeV1TraceSamplingConfig({
  /// Sampler of distributed tracing. OFF is the default value.
  final pulumi.Input<GoogleCloudApigeeV1TraceSamplingConfigSampler?>? sampler,

  /// Field sampling rate. This value is only applicable when using the PROBABILITY sampler. The supported values are &gt; 0 and &lt;= 0.5.
  final pulumi.Input<double?>? samplingRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sampler':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1TraceSamplingConfigSampler,
            String
          >(sampler, (value) => value.wireValue),
      'samplingRate': ?samplingRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sampler: pulumi.decodeEnumOptionalInput(
        map['sampler'],
        GoogleCloudApigeeV1TraceSamplingConfigSampler.fromValue,
      ),
      samplingRate: pulumi.decodeOptionalInput(
        map['samplingRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
