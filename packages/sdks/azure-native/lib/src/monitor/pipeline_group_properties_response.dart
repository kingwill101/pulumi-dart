// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exporter_response.dart';
import 'networking_configuration_response.dart';
import 'processor_response.dart';
import 'receiver_response.dart';
import 'service_response.dart';

/// Properties that need to be specified to create a new pipeline group instance.
class const PipelineGroupPropertiesResponse({
  /// The exporters specified for a pipeline group instance.
  required final pulumi.Input<List<ExporterResponse>> exporters,

  /// Networking configurations for the pipeline group instance.
  final pulumi.Input<List<NetworkingConfigurationResponse>?>?
  networkingConfigurations,

  /// The processors specified for a pipeline group instance.
  required final pulumi.Input<List<ProcessorResponse>> processors,

  /// The provisioning state of a pipeline group instance. Set to Succeeded if everything is healthy.
  required final pulumi.Input<String> provisioningState,

  /// The receivers specified for a pipeline group instance.
  required final pulumi.Input<List<ReceiverResponse>> receivers,

  /// Defines the amount of replicas of the pipeline group instance.
  final pulumi.Input<int?>? replicas,

  /// The service section for a given pipeline group instance.
  required final pulumi.Input<ServiceResponse> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exporters':
          pulumi.Input.mapInputValue<
            List<ExporterResponse>,
            List<Map<String, dynamic>>
          >(
            exporters,
            (value) =>
                pulumi.Input.encodeList<ExporterResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'networkingConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkingConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkingConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkingConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processors':
          pulumi.Input.mapInputValue<
            List<ProcessorResponse>,
            List<Map<String, dynamic>>
          >(
            processors,
            (value) =>
                pulumi.Input.encodeList<
                  ProcessorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'receivers':
          pulumi.Input.mapInputValue<
            List<ReceiverResponse>,
            List<Map<String, dynamic>>
          >(
            receivers,
            (value) =>
                pulumi.Input.encodeList<ReceiverResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'replicas': ?replicas,
      'service':
          pulumi.Input.mapInputValue<ServiceResponse, Map<String, dynamic>>(
            service,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exporters: pulumi.decodeInput(
        map['exporters'],
        (value) => pulumi.decodeObjectList(value, ExporterResponse.fromMap),
      ),
      networkingConfigurations: pulumi.decodeOptionalInput(
        map['networkingConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkingConfigurationResponse.fromMap,
        ),
      ),
      processors: pulumi.decodeInput(
        map['processors'],
        (value) => pulumi.decodeObjectList(value, ProcessorResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      receivers: pulumi.decodeInput(
        map['receivers'],
        (value) => pulumi.decodeObjectList(value, ReceiverResponse.fromMap),
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      service: pulumi.decodeObjectInput(
        map['service'],
        ServiceResponse.fromMap,
      ),
    );
  }
}
