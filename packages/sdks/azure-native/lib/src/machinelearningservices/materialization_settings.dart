// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'materialization_compute_resource.dart';
import 'notification_setting.dart';
import 'recurrence_trigger.dart';

class MaterializationSettings {
  /// Specifies the notification details
  final pulumi.Input<NotificationSetting?>? notification;

  /// Specifies the compute resource settings
  final pulumi.Input<MaterializationComputeResource?>? resource;

  /// Specifies the schedule details
  final pulumi.Input<RecurrenceTrigger?>? schedule;

  /// Specifies the spark compute settings
  final pulumi.Input<Map<String, String>?>? sparkConfiguration;

  /// Specifies the stores to which materialization should happen
  final pulumi.Input<dynamic>? storeType;

  /// Creates a new [MaterializationSettings].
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
    pulumi.Input<dynamic>? storeType,
  }) : storeType = storeType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notification':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationSetting,
            Map<String, dynamic>
          >(notification, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            MaterializationComputeResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            RecurrenceTrigger,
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
        NotificationSetting.fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        MaterializationComputeResource.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        RecurrenceTrigger.fromMap,
      ),
      sparkConfiguration: pulumi.decodeOptionalInput(
        map['sparkConfiguration'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      storeType: pulumi.decodeOptionalInput(map['storeType'], (value) => value),
    );
  }
}
