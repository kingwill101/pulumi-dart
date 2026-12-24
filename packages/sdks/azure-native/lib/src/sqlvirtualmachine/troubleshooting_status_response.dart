// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'troubleshooting_additional_properties_response.dart';

/// Status of last troubleshooting operation on this SQL VM
class TroubleshootingStatusResponse {
  /// End time in UTC timezone.
  final pulumi.Input<String> endTimeUtc;

  /// Last troubleshooting trigger time in UTC timezone
  final pulumi.Input<String> lastTriggerTimeUtc;

  /// Troubleshooting properties
  final pulumi.Input<TroubleshootingAdditionalPropertiesResponse> properties;

  /// Root cause of the issue
  final pulumi.Input<String> rootCause;

  /// Start time in UTC timezone.
  final pulumi.Input<String> startTimeUtc;

  /// SQL VM troubleshooting scenario.
  final pulumi.Input<String> troubleshootingScenario;

  /// Creates a new [TroubleshootingStatusResponse].
  /// [endTimeUtc] End time in UTC timezone.
  /// [lastTriggerTimeUtc] Last troubleshooting trigger time in UTC timezone
  /// [properties] Troubleshooting properties
  /// [rootCause] Root cause of the issue
  /// [startTimeUtc] Start time in UTC timezone.
  /// [troubleshootingScenario] SQL VM troubleshooting scenario.
  new({
    required this.endTimeUtc,
    required this.lastTriggerTimeUtc,
    required this.properties,
    required this.rootCause,
    required this.startTimeUtc,
    pulumi.Input<String>? troubleshootingScenario,
  }) : troubleshootingScenario =
           troubleshootingScenario ??
           pulumi.Input.fromValue('UnhealthyReplica');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeUtc': endTimeUtc,
      'lastTriggerTimeUtc': lastTriggerTimeUtc,
      'properties':
          pulumi.Input.mapInputValue<
            TroubleshootingAdditionalPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'rootCause': rootCause,
      'startTimeUtc': startTimeUtc,
      'troubleshootingScenario': troubleshootingScenario,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      lastTriggerTimeUtc: pulumi.decodeInput(
        map['lastTriggerTimeUtc'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        TroubleshootingAdditionalPropertiesResponse.fromMap,
      ),
      rootCause: pulumi.decodeInput(map['rootCause'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      troubleshootingScenario: pulumi.decodeInput(
        map['troubleshootingScenario'],
        pulumi.decodeString,
      ),
    );
  }
}
