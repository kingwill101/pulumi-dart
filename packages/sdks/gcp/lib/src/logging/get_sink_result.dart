// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sink_bigquery_option.dart';
import 'get_sink_exclusion.dart';

/// Result data returned by getSink.
class const GetSinkResult({
  /// Options that affect sinks exporting data to BigQuery. Structure is documented below.
  final List<GetSinkBigqueryOption>? bigqueryOptions,
  final String? deletionPolicy,

  /// A description of this exclusion.
  final String? description,

  /// The destination of the sink (or, in other words, where logs are written to).
  final String? destination,

  /// Whether this exclusion is disabled and it does not exclude any log entries.
  final bool? disabled,

  /// Log entries that match any of the exclusion filters are not exported. Structure is documented below.
  final List<GetSinkExclusion>? exclusions,

  /// An advanced logs filter that matches the log entries to be excluded.
  final String? filter,
  final String? id,

  /// A client-assigned identifier, such as `load-balancer-exclusion`.
  final String? name,

  /// The identity associated with this sink. This identity must be granted write access to the configured `destination`.
  final String? writerIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryOptions': ?switch (bigqueryOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSinkBigqueryOption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'destination': ?destination,
      'disabled': ?disabled,
      'exclusions': ?switch (exclusions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSinkExclusion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filter': ?filter,
      'id': ?id,
      'name': ?name,
      'writerIdentity': ?writerIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryOptions: pulumi.decodeOptional(
        map['bigqueryOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetSinkBigqueryOption.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptional(
        map['destination'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      exclusions: pulumi.decodeOptional(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(value, GetSinkExclusion.fromMap),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      writerIdentity: pulumi.decodeOptional(
        map['writerIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
