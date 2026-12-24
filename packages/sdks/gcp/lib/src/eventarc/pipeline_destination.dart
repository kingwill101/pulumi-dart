// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_destination_authentication_config.dart';
import 'pipeline_destination_http_endpoint.dart';
import 'pipeline_destination_network_config.dart';
import 'pipeline_destination_output_payload_format.dart';

class const PipelineDestination({
  /// Represents a config used to authenticate message requests.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationAuthenticationConfig?>?
  authenticationConfig,

  /// Represents a HTTP endpoint destination.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationHttpEndpoint?>? httpEndpoint,

  /// The resource name of the Message Bus to which events should be
  /// published. The Message Bus resource should exist in the same project as
  /// the Pipeline. Format:
  /// `projects/{project}/locations/{location}/messageBuses/{message_bus}`
  final pulumi.Input<String?>? messageBus,

  /// Represents a network config to be used for destination resolution and
  /// connectivity.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationNetworkConfig?>? networkConfig,

  /// Represents the format of message data.
  /// Structure is documented below.
  final pulumi.Input<PipelineDestinationOutputPayloadFormat?>?
  outputPayloadFormat,

  /// The resource name of the Pub/Sub topic to which events should be
  /// published. Format:
  /// `projects/{project}/locations/{location}/topics/{topic}`
  final pulumi.Input<String?>? topic,

  /// The resource name of the Workflow whose Executions are triggered by
  /// the events. The Workflow resource should be deployed in the same
  /// project as the Pipeline. Format:
  /// `projects/{project}/locations/{location}/workflows/{workflow}`
  final pulumi.Input<String?>? workflow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationAuthenticationConfig,
            Map<String, dynamic>
          >(authenticationConfig, (value) => value.toMap()),
      'httpEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationHttpEndpoint,
            Map<String, dynamic>
          >(httpEndpoint, (value) => value.toMap()),
      'messageBus': ?messageBus,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationNetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'outputPayloadFormat':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineDestinationOutputPayloadFormat,
            Map<String, dynamic>
          >(outputPayloadFormat, (value) => value.toMap()),
      'topic': ?topic,
      'workflow': ?workflow,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationConfig: pulumi.decodeOptionalObjectInput(
        map['authenticationConfig'],
        PipelineDestinationAuthenticationConfig.fromMap,
      ),
      httpEndpoint: pulumi.decodeOptionalObjectInput(
        map['httpEndpoint'],
        PipelineDestinationHttpEndpoint.fromMap,
      ),
      messageBus: pulumi.decodeOptionalInput(
        map['messageBus'],
        pulumi.decodeString,
      ),
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        PipelineDestinationNetworkConfig.fromMap,
      ),
      outputPayloadFormat: pulumi.decodeOptionalObjectInput(
        map['outputPayloadFormat'],
        PipelineDestinationOutputPayloadFormat.fromMap,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
      workflow: pulumi.decodeOptionalInput(
        map['workflow'],
        pulumi.decodeString,
      ),
    );
  }
}
