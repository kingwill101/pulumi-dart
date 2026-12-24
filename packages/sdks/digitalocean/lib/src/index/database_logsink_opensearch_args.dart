// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_logsink_opensearch_database_logsink_opensearch_args_doc}
/// The set of arguments for DatabaseLogsinkOpensearch.
/// {@endtemplate}
/// {@macro pulumi_index_database_logsink_opensearch_database_logsink_opensearch_args_doc}
class const DatabaseLogsinkOpensearchArgs({
  /// CA certificate for TLS verification in PEM format. Can be specified using `file()` function. This field is marked as sensitive.
  final pulumi.Input<String?>? caCert,

  /// UUID of the source database cluster that will forward logs.
  required final pulumi.Input<String> clusterId,

  /// HTTPS URL to the OpenSearch or Elasticsearch cluster (e.g., `https://host:port`). **Note**: Only HTTPS URLs are supported.
  required final pulumi.Input<String> endpoint,

  /// Maximum number of days to retain indices. Must be 1 or greater.
  final pulumi.Input<int?>? indexDaysMax,

  /// Prefix for the indices where logs will be stored.
  required final pulumi.Input<String> indexPrefix,

  /// Display name for the logsink. **Note**: This is immutable; changing it will force recreation of the resource.
  final pulumi.Input<String?>? name,

  /// Request timeout for log deliveries in seconds. Must be 1 or greater.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCert': ?caCert,
      'clusterId': clusterId,
      'endpoint': endpoint,
      'indexDaysMax': ?indexDaysMax,
      'indexPrefix': indexPrefix,
      'name': ?name,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCert: pulumi.decodeOptionalInput(map['caCert'], pulumi.decodeString),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      indexDaysMax: pulumi.decodeOptionalInput(
        map['indexDaysMax'],
        pulumi.decodeInt,
      ),
      indexPrefix: pulumi.decodeInput(map['indexPrefix'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
