// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'materialization_compute_resource_response.dart';
import 'notification_setting_response.dart';
import 'recurrence_trigger_response.dart';

class MaterializationSettingsResponse {
  /// Specifies the notification details
  final pulumi.Input<NotificationSettingResponse?>? notification;

  /// Specifies the compute resource settings
  final pulumi.Input<MaterializationComputeResourceResponse?>? resource;

  /// Specifies the schedule details
  final pulumi.Input<RecurrenceTriggerResponse?>? schedule;

  /// Specifies the spark compute settings
  final pulumi.Input<Map<String, String>?>? sparkConfiguration;

  /// Specifies the stores to which materialization should happen
  final pulumi.Input<String?>? storeType;

  /// Creates a new [MaterializationSettingsResponse].
  /// [notification] Specifies the notification details
  /// [resource] Specifies the compute resource settings
  /// [schedule] Specifies the schedule details
  /// [sparkConfiguration] Specifies the spark compute settings
  /// [storeType] Specifies the stores to which materialization should happen
  new({
    this.notification,
    this.resource,
    this.schedule,
    this.sparkConfiguration,
    pulumi.Input<String?>? storeType,
  }) : storeType = storeType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notification':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSettingResponse,
            Map<String, dynamic>
          >(notification, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            MaterializationComputeResourceResponse,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            RecurrenceTriggerResponse,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'sparkConfiguration': ?sparkConfiguration,
      'storeType': ?storeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notification: pulumi.decodeOptionalObjectInput(
        map['notification'],
        NotificationSettingResponse.fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        MaterializationComputeResourceResponse.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        RecurrenceTriggerResponse.fromMap,
      ),
      sparkConfiguration: pulumi.decodeOptionalInput(
        map['sparkConfiguration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storeType: pulumi.decodeOptionalInput(
        map['storeType'],
        pulumi.decodeString,
      ),
    );
  }
}
