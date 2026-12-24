// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_event_receiver.dart';

/// {@template pulumi_testbase_customer_event_args_doc}
/// The set of arguments for CustomerEvent.
/// {@endtemplate}
/// {@macro pulumi_testbase_customer_event_args_doc}
class const CustomerEventArgs({
  /// The resource name of the Test Base Customer event.
  final pulumi.Input<String?>? customerEventName,

  /// The name of the event subscribed to.
  required final pulumi.Input<String> eventName,

  /// The notification event receivers.
  required final pulumi.Input<List<NotificationEventReceiver>> receivers,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerEventName': ?customerEventName,
      'eventName': eventName,
      'receivers':
          pulumi.Input.mapInputValue<
            List<NotificationEventReceiver>,
            List<Map<String, dynamic>>
          >(
            receivers,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationEventReceiver,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerEventName: pulumi.decodeOptionalInput(
        map['customerEventName'],
        pulumi.decodeString,
      ),
      eventName: pulumi.decodeInput(map['eventName'], pulumi.decodeString),
      receivers: pulumi.decodeInput(
        map['receivers'],
        (value) =>
            pulumi.decodeObjectList(value, NotificationEventReceiver.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
