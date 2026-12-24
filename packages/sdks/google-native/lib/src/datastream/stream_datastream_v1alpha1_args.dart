// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backfill_all_strategy_datastream_v1alpha1.dart';
import 'destination_config_datastream_v1alpha1.dart';
import 'source_config_datastream_v1alpha1.dart';
import 'stream_state_datastream_v1alpha1.dart';

/// {@template pulumi_datastream_v1alpha1_stream_datastream_v1alpha1_args_doc}
/// The set of arguments for Stream.
/// {@endtemplate}
/// {@macro pulumi_datastream_v1alpha1_stream_datastream_v1alpha1_args_doc}
class const StreamDatastreamV1alpha1Args({
  /// Automatically backfill objects included in the stream source configuration. Specific objects can be excluded.
  final pulumi.Input<BackfillAllStrategyDatastreamV1alpha1?>? backfillAll,

  /// Do not automatically backfill any objects.
  final pulumi.Input<Map<String, dynamic>?>? backfillNone,

  /// Immutable. A reference to a KMS encryption key. If provided, it will be used to encrypt the data. If left blank, data will be encrypted using an internal Stream-specific encryption key provisioned through KMS.
  final pulumi.Input<String?>? customerManagedEncryptionKey,

  /// Destination connection profile configuration.
  required final pulumi.Input<DestinationConfigDatastreamV1alpha1>
  destinationConfig,

  /// Display name.
  required final pulumi.Input<String> displayName,

  /// Optional. Create the stream without validating it.
  final pulumi.Input<bool?>? force,

  /// Labels.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. A request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Source connection profile configuration.
  required final pulumi.Input<SourceConfigDatastreamV1alpha1> sourceConfig,

  /// The state of the stream.
  final pulumi.Input<StreamStateDatastreamV1alpha1?>? state,

  /// Required. The stream identifier.
  required final pulumi.Input<String> streamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backfillAll':
          ?pulumi.Input.mapOptionalInputValue<
            BackfillAllStrategyDatastreamV1alpha1,
            Map<String, dynamic>
          >(backfillAll, (value) => value.toMap()),
      'backfillNone': ?backfillNone,
      'customerManagedEncryptionKey': ?customerManagedEncryptionKey,
      'destinationConfig':
          pulumi.Input.mapInputValue<
            DestinationConfigDatastreamV1alpha1,
            Map<String, dynamic>
          >(destinationConfig, (value) => value.toMap()),
      'displayName': displayName,
      'force': ?force,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
      'sourceConfig':
          pulumi.Input.mapInputValue<
            SourceConfigDatastreamV1alpha1,
            Map<String, dynamic>
          >(sourceConfig, (value) => value.toMap()),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            StreamStateDatastreamV1alpha1,
            String
          >(state, (value) => value.wireValue),
      'streamId': streamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backfillAll: pulumi.decodeOptionalObjectInput(
        map['backfillAll'],
        BackfillAllStrategyDatastreamV1alpha1.fromMap,
      ),
      backfillNone: pulumi.decodeOptionalInput(
        map['backfillNone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      customerManagedEncryptionKey: pulumi.decodeOptionalInput(
        map['customerManagedEncryptionKey'],
        pulumi.decodeString,
      ),
      destinationConfig: pulumi.decodeObjectInput(
        map['destinationConfig'],
        DestinationConfigDatastreamV1alpha1.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      sourceConfig: pulumi.decodeObjectInput(
        map['sourceConfig'],
        SourceConfigDatastreamV1alpha1.fromMap,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        StreamStateDatastreamV1alpha1.fromValue,
      ),
      streamId: pulumi.decodeInput(map['streamId'], pulumi.decodeString),
    );
  }
}
