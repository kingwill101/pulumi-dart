// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databoxedge_get_periodic_timer_event_trigger_args_doc}
/// Arguments for getPeriodicTimerEventTrigger.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_get_periodic_timer_event_trigger_args_doc}
class const GetPeriodicTimerEventTriggerArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The trigger name.
  required final pulumi.Input<String> name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
