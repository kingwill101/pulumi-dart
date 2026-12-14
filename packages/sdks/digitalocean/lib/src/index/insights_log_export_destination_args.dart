// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'insights_log_export_destination_header.dart';

/// {@template pulumi_index_insights_log_export_destination_insights_log_export_destination_args_doc}
/// The set of arguments for InsightsLogExportDestination.
/// {@endtemplate}
/// {@macro pulumi_index_insights_log_export_destination_insights_log_export_destination_args_doc}
class InsightsLogExportDestinationArgs {
  /// Whether logs are sent to this destination. Defaults to `true`.
  final pulumi.Input<bool?>? enabled;
  /// The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  final pulumi.Input<String> endpoint;
  /// One or more headers sent with each export request. At most 20 headers.
  final pulumi.Input<List<InsightsLogExportDestinationHeader>?>? headers;
  /// The destination's display name. Must be unique within the team.
  final pulumi.Input<String?>? name;

  /// Creates a new [InsightsLogExportDestinationArgs].
  /// [enabled] Whether logs are sent to this destination. Defaults to `true`.
  /// [endpoint] The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  /// [headers] One or more headers sent with each export request. At most 20 headers.
  /// [name] The destination's display name. Must be unique within the team.
  const InsightsLogExportDestinationArgs({
    this.enabled,
    required this.endpoint,
    this.headers,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpoint': endpoint,
      'headers': ?pulumi.Input.mapOptionalInputValue<List<InsightsLogExportDestinationHeader>, List<Map<String, dynamic>>>(headers, (value) => pulumi.Input.encodeList<InsightsLogExportDestinationHeader, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
    };
  }

  factory InsightsLogExportDestinationArgs.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportDestinationArgs(
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      endpoint: pulumi.Input.fromValue(map['endpoint'] as String),
      headers: (() { final guardedValue = map['headers']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<InsightsLogExportDestinationHeader>(guardedValue, (value) => InsightsLogExportDestinationHeader.fromMap((value as Map).cast<String, dynamic>()))); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
