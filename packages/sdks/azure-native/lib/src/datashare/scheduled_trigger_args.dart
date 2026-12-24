// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_scheduled_trigger_args_doc}
/// The set of arguments for ScheduledTrigger.
/// {@endtemplate}
/// {@macro pulumi_datashare_scheduled_trigger_args_doc}
class const ScheduledTriggerArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Kind of synchronization on trigger.
  /// Expected value is 'ScheduleBased'.
  required final pulumi.Input<String> kind,

  /// Recurrence Interval
  required final pulumi.Input<dynamic> recurrenceInterval,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share subscription which will hold the data set sink.
  required final pulumi.Input<String> shareSubscriptionName,

  /// Synchronization mode
  final pulumi.Input<dynamic>? synchronizationMode,

  /// Synchronization time
  required final pulumi.Input<String> synchronizationTime,

  /// The name of the trigger.
  final pulumi.Input<String?>? triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'kind': kind,
      'recurrenceInterval': recurrenceInterval,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'synchronizationMode': ?synchronizationMode,
      'synchronizationTime': synchronizationTime,
      'triggerName': ?triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      recurrenceInterval: pulumi.decodeInput(
        map['recurrenceInterval'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      synchronizationMode: pulumi.decodeOptionalInput(
        map['synchronizationMode'],
        (value) => value,
      ),
      synchronizationTime: pulumi.decodeInput(
        map['synchronizationTime'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeOptionalInput(
        map['triggerName'],
        pulumi.decodeString,
      ),
    );
  }
}
