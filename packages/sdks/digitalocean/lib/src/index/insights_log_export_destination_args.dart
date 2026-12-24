// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_log_export_destination_header.dart';

/// {@template pulumi_index_insights_log_export_destination_insights_log_export_destination_args_doc}
/// The set of arguments for InsightsLogExportDestination.
/// {@endtemplate}
/// {@macro pulumi_index_insights_log_export_destination_insights_log_export_destination_args_doc}
class const InsightsLogExportDestinationArgs({
  /// Whether logs are sent to this destination. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  required final pulumi.Input<String> endpoint,

  /// One or more headers sent with each export request. At most 20 headers.
  final pulumi.Input<List<InsightsLogExportDestinationHeader>?>? headers,

  /// The destination's display name. Must be unique within the team.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpoint': endpoint,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightsLogExportDestinationHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  InsightsLogExportDestinationHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightsLogExportDestinationHeader.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
