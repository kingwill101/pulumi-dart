// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseLogsinkOpensearch resources.
class const DatabaseLogsinkOpensearchState({
  /// CA certificate for TLS verification in PEM format. Can be specified using `file()` function. This field is marked as sensitive.
  final pulumi.Input<String?>? caCert,

  /// UUID of the source database cluster that will forward logs.
  final pulumi.Input<String?>? clusterId,

  /// HTTPS URL to the OpenSearch or Elasticsearch cluster (e.g., `https://host:port`). **Note**: Only HTTPS URLs are supported.
  final pulumi.Input<String?>? endpoint,

  /// Maximum number of days to retain indices. Must be 1 or greater.
  final pulumi.Input<int?>? indexDaysMax,

  /// Prefix for the indices where logs will be stored.
  final pulumi.Input<String?>? indexPrefix,

  /// The unique identifier for the logsink as returned by the DigitalOcean API.
  final pulumi.Input<String?>? logsinkId,

  /// Display name for the logsink. **Note**: This is immutable; changing it will force recreation of the resource.
  final pulumi.Input<String?>? name,

  /// Request timeout for log deliveries in seconds. Must be 1 or greater.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCert': ?caCert,
      'clusterId': ?clusterId,
      'endpoint': ?endpoint,
      'indexDaysMax': ?indexDaysMax,
      'indexPrefix': ?indexPrefix,
      'logsinkId': ?logsinkId,
      'name': ?name,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCert: pulumi.decodeOptionalInput(map['caCert'], pulumi.decodeString),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      indexDaysMax: pulumi.decodeOptionalInput(
        map['indexDaysMax'],
        pulumi.decodeInt,
      ),
      indexPrefix: pulumi.decodeOptionalInput(
        map['indexPrefix'],
        pulumi.decodeString,
      ),
      logsinkId: pulumi.decodeOptionalInput(
        map['logsinkId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
