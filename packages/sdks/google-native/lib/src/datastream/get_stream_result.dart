// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backfill_all_strategy_response.dart';
import 'destination_config_response.dart';
import 'error_response.dart';
import 'source_config_response.dart';

/// Result data returned by getStream.
class const GetStreamResult({
  /// Automatically backfill objects included in the stream source configuration. Specific objects can be excluded.
  final BackfillAllStrategyResponse? backfillAll,

  /// Do not automatically backfill any objects.
  final Map<String, dynamic>? backfillNone,

  /// The creation time of the stream.
  final String? createTime,

  /// Immutable. A reference to a KMS encryption key. If provided, it will be used to encrypt the data. If left blank, data will be encrypted using an internal Stream-specific encryption key provisioned through KMS.
  final String? customerManagedEncryptionKey,

  /// Destination connection profile configuration.
  final DestinationConfigResponse? destinationConfig,

  /// Display name.
  final String? displayName,

  /// Errors on the Stream.
  final List<ErrorResponse>? errors,

  /// Labels.
  final Map<String, String>? labels,

  /// If the stream was recovered, the time of the last recovery. Note: This field is currently experimental.
  final String? lastRecoveryTime,

  /// The stream's name.
  final String? name,

  /// Source connection profile configuration.
  final SourceConfigResponse? sourceConfig,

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
          pulumi.Input.encodeList<ErrorResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'lastRecoveryTime': ?lastRecoveryTime,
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
        BackfillAllStrategyResponse.fromMap,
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
        DestinationConfigResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ErrorResponse.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastRecoveryTime: pulumi.decodeOptional(
        map['lastRecoveryTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceConfig: pulumi.decodeNullableObject(
        map['sourceConfig'],
        SourceConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
