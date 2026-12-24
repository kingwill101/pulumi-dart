// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backfill_all_strategy_response_datastream_v1alpha1.dart';
import 'destination_config_response_datastream_v1alpha1.dart';
import 'error_response_datastream_v1alpha1.dart';
import 'source_config_response_datastream_v1alpha1.dart';

/// Result data returned by getStream.
class const GetStreamDatastreamV1alpha1Result({
  /// Automatically backfill objects included in the stream source configuration. Specific objects can be excluded.
  final BackfillAllStrategyResponseDatastreamV1alpha1? backfillAll,

  /// Do not automatically backfill any objects.
  final Map<String, dynamic>? backfillNone,

  /// The creation time of the stream.
  final String? createTime,

  /// Immutable. A reference to a KMS encryption key. If provided, it will be used to encrypt the data. If left blank, data will be encrypted using an internal Stream-specific encryption key provisioned through KMS.
  final String? customerManagedEncryptionKey,

  /// Destination connection profile configuration.
  final DestinationConfigResponseDatastreamV1alpha1? destinationConfig,

  /// Display name.
  final String? displayName,

  /// Errors on the Stream.
  final List<ErrorResponseDatastreamV1alpha1>? errors,

  /// Labels.
  final Map<String, String>? labels,

  /// The stream's name.
  final String? name,

  /// Source connection profile configuration.
  final SourceConfigResponseDatastreamV1alpha1? sourceConfig,

  /// The state of the stream.
  final String? state,

  /// The last update time of the stream.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backfillAll': ?backfillAll?.toMap(),
      'backfillNone': ?backfillNone,
      'createTime': ?createTime,
      'customerManagedEncryptionKey': ?customerManagedEncryptionKey,
      'destinationConfig': ?destinationConfig?.toMap(),
      'displayName': ?displayName,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ErrorResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'name': ?name,
      'sourceConfig': ?sourceConfig?.toMap(),
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backfillAll: pulumi.decodeNullableObject(
        map['backfillAll'],
        BackfillAllStrategyResponseDatastreamV1alpha1.fromMap,
      ),
      backfillNone: pulumi.decodeOptional(
        map['backfillNone'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customerManagedEncryptionKey: pulumi.decodeOptional(
        map['customerManagedEncryptionKey'],
        pulumi.decodeString,
      ),
      destinationConfig: pulumi.decodeNullableObject(
        map['destinationConfig'],
        DestinationConfigResponseDatastreamV1alpha1.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          ErrorResponseDatastreamV1alpha1.fromMap,
        ),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceConfig: pulumi.decodeNullableObject(
        map['sourceConfig'],
        SourceConfigResponseDatastreamV1alpha1.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
