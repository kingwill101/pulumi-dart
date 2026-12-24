// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_connection_response.dart';
import 'subscriber_response.dart';

/// Properties of pipeline
class const PipelinePropertiesResponse({
  /// Connections associated with pipeline
  required final pulumi.Input<List<PipelineConnectionResponse>> connections,

  /// Display name of this pipeline
  final pulumi.Input<String?>? displayName,

  /// The flow types allowed for this pipeline
  final pulumi.Input<List<String>?>? flowTypes,

  /// The policies for this pipeline
  final pulumi.Input<List<String>?>? policies,

  /// Provisioning state of the pipeline
  required final pulumi.Input<String> provisioningState,

  /// Remote cloud of the data to be transferred or received
  required final pulumi.Input<String> remoteCloud,

  /// Subscribers of this resource
  final pulumi.Input<List<SubscriberResponse>?>? subscribers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          pulumi.Input.mapInputValue<
            List<PipelineConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': ?displayName,
      'flowTypes': ?flowTypes,
      'policies': ?policies,
      'provisioningState': provisioningState,
      'remoteCloud': remoteCloud,
      'subscribers':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberResponse>,
            List<Map<String, dynamic>>
          >(
            subscribers,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriberResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeInput(
        map['connections'],
        (value) =>
            pulumi.decodeObjectList(value, PipelineConnectionResponse.fromMap),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      flowTypes: pulumi.decodeOptionalInput(
        map['flowTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteCloud: pulumi.decodeInput(map['remoteCloud'], pulumi.decodeString),
      subscribers: pulumi.decodeOptionalInput(
        map['subscribers'],
        (value) => pulumi.decodeObjectList(value, SubscriberResponse.fromMap),
      ),
    );
  }
}
