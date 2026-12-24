// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_log_export_destination_header.dart';
import 'insights_log_export_destination_status.dart';

/// Input properties used for looking up and filtering InsightsLogExportDestination resources.
class const InsightsLogExportDestinationState({
  /// The time the destination was created.
  final pulumi.Input<String?>? createdAt,

  /// Whether logs are sent to this destination. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  final pulumi.Input<String?>? endpoint,

  /// One or more headers sent with each export request. At most 20 headers.
  final pulumi.Input<List<InsightsLogExportDestinationHeader>?>? headers,

  /// The destination's display name. Must be unique within the team.
  final pulumi.Input<String?>? name,

  /// Delivery status of the destination.
  final pulumi.Input<List<InsightsLogExportDestinationStatus>?>? statuses,

  /// The time the destination was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The UUID of the destination.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'endpoint': ?endpoint,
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
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<InsightsLogExportDestinationStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  InsightsLogExportDestinationStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightsLogExportDestinationHeader.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          InsightsLogExportDestinationStatus.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
