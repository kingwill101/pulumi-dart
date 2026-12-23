// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'insights_log_export_destination_header.dart';
import 'insights_log_export_destination_status.dart';

/// Input properties used for looking up and filtering InsightsLogExportDestination resources.
class InsightsLogExportDestinationState {
  /// The time the destination was created.
  final pulumi.Input<String?>? createdAt;
  /// Whether logs are sent to this destination. Defaults to `true`.
  final pulumi.Input<bool?>? enabled;
  /// The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  final pulumi.Input<String?>? endpoint;
  /// One or more headers sent with each export request. At most 20 headers.
  final pulumi.Input<List<InsightsLogExportDestinationHeader>?>? headers;
  /// The destination's display name. Must be unique within the team.
  final pulumi.Input<String?>? name;
  /// Delivery status of the destination.
  final pulumi.Input<List<InsightsLogExportDestinationStatus>?>? statuses;
  /// The time the destination was last updated.
  final pulumi.Input<String?>? updatedAt;
  /// The UUID of the destination.
  final pulumi.Input<String?>? uuid;

  /// Creates a new [InsightsLogExportDestinationState].
  /// [createdAt] The time the destination was created.
  /// [enabled] Whether logs are sent to this destination. Defaults to `true`.
  /// [endpoint] The HTTPS OTLP/HTTP base URL. Credentials must not appear in the URL.
  /// [headers] One or more headers sent with each export request. At most 20 headers.
  /// [name] The destination's display name. Must be unique within the team.
  /// [statuses] Delivery status of the destination.
  /// [updatedAt] The time the destination was last updated.
  /// [uuid] The UUID of the destination.
  const InsightsLogExportDestinationState({
    this.createdAt,
    this.enabled,
    this.endpoint,
    this.headers,
    this.name,
    this.statuses,
    this.updatedAt,
    this.uuid,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'endpoint': ?endpoint,
      'headers': ?pulumi.Input.mapOptionalInputValue<List<InsightsLogExportDestinationHeader>, List<Map<String, dynamic>>>(headers, (value) => pulumi.Input.encodeList<InsightsLogExportDestinationHeader, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
      'statuses': ?pulumi.Input.mapOptionalInputValue<List<InsightsLogExportDestinationStatus>, List<Map<String, dynamic>>>(statuses, (value) => pulumi.Input.encodeList<InsightsLogExportDestinationStatus, Map<String, dynamic>>(value, (value) => value.toMap())),
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory InsightsLogExportDestinationState.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportDestinationState(
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      endpoint: (() { final guardedValue = map['endpoint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      headers: (() { final guardedValue = map['headers']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<InsightsLogExportDestinationHeader>(guardedValue, (value) => InsightsLogExportDestinationHeader.fromMap((value as Map).cast<String, dynamic>()))); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      statuses: (() { final guardedValue = map['statuses']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<InsightsLogExportDestinationStatus>(guardedValue, (value) => InsightsLogExportDestinationStatus.fromMap((value as Map).cast<String, dynamic>()))); })(),
      updatedAt: (() { final guardedValue = map['updatedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      uuid: (() { final guardedValue = map['uuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
