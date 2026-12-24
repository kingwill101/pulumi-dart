// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_internal_monitoring_pipeline_sink_description_response.dart';

/// Describes the diagnostics options available
class const DiagnosticsDescriptionResponse({
  /// The sinks to be used if diagnostics is enabled. Sink choices can be overridden at the service and code package level.
  final pulumi.Input<List<String>?>? defaultSinkRefs,

  /// Status of whether or not sinks are enabled.
  final pulumi.Input<bool?>? enabled,

  /// List of supported sinks that can be referenced.
  final pulumi.Input<
    List<AzureInternalMonitoringPipelineSinkDescriptionResponse>?
  >?
  sinks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSinkRefs': ?defaultSinkRefs,
      'enabled': ?enabled,
      'sinks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureInternalMonitoringPipelineSinkDescriptionResponse>,
            List<Map<String, dynamic>>
          >(
            sinks,
            (value) =>
                pulumi.Input.encodeList<
                  AzureInternalMonitoringPipelineSinkDescriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSinkRefs: pulumi.decodeOptionalInput(
        map['defaultSinkRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      sinks: pulumi.decodeOptionalInput(
        map['sinks'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureInternalMonitoringPipelineSinkDescriptionResponse.fromMap,
        ),
      ),
    );
  }
}
