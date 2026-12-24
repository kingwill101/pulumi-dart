// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_waiting_room_event_waiting_room_event_args_doc}
/// The set of arguments for WaitingRoomEvent.
/// {@endtemplate}
/// {@macro pulumi_index_waiting_room_event_waiting_room_event_args_doc}
class const WaitingRoomEventArgs({
  /// If set, the event will override the waiting room's `customPageHtml` property while it is active. If null, the event will inherit it.
  final pulumi.Input<String?>? customPageHtml,

  /// A note that you can use to add more details about the event.
  final pulumi.Input<String?>? description,

  /// If set, the event will override the waiting room's `disableSessionRenewal` property while it is active. If null, the event will inherit it.
  final pulumi.Input<bool?>? disableSessionRenewal,

  /// An ISO 8601 timestamp that marks the end of the event.
  required final pulumi.Input<String> eventEndTime,

  /// An ISO 8601 timestamp that marks the start of the event. At this time, queued users will be processed with the event's configuration. The start time must be at least one minute before `eventEndTime`.
  required final pulumi.Input<String> eventStartTime,

  /// A unique name to identify the event. Only alphanumeric characters, hyphens and underscores are allowed.
  required final pulumi.Input<String> name,

  /// If set, the event will override the waiting room's `newUsersPerMinute` property while it is active. If null, the event will inherit it. This can only be set if the event's `totalActiveUsers` property is also set.
  final pulumi.Input<int?>? newUsersPerMinute,

  /// An ISO 8601 timestamp that marks when to begin queueing all users before the event starts. The prequeue must start at least five minutes before `eventStartTime`.
  final pulumi.Input<String?>? prequeueStartTime,

  /// If set, the event will override the waiting room's `queueingMethod` property while it is active. If null, the event will inherit it.
  final pulumi.Input<String?>? queueingMethod,

  /// If set, the event will override the waiting room's `sessionDuration` property while it is active. If null, the event will inherit it.
  final pulumi.Input<int?>? sessionDuration,

  /// If enabled, users in the prequeue will be shuffled randomly at the `eventStartTime`. Requires that `prequeueStartTime` is not null. This is useful for situations when many users will join the event prequeue at the same time and you want to shuffle them to ensure fairness. Naturally, it makes the most sense to enable this feature when the `queueingMethod` during the event respects ordering such as **fifo**, or else the shuffling may be unnecessary.
  final pulumi.Input<bool?>? shuffleAtEventStart,

  /// Suspends or allows an event. If set to `true`, the event is ignored and traffic will be handled based on the waiting room configuration.
  final pulumi.Input<bool?>? suspended,

  /// If set, the event will override the waiting room's `totalActiveUsers` property while it is active. If null, the event will inherit it. This can only be set if the event's `newUsersPerMinute` property is also set.
  final pulumi.Input<int?>? totalActiveUsers,

  /// If set, the event will override the waiting room's `turnstileAction` property while it is active. If null, the event will inherit it.
  /// Available values: "log", "infiniteQueue".
  final pulumi.Input<String?>? turnstileAction,

  /// If set, the event will override the waiting room's `turnstileMode` property while it is active. If null, the event will inherit it.
  /// Available values: "off", "invisible", "visible*non*interactive", "visibleManaged".
  final pulumi.Input<String?>? turnstileMode,
  required final pulumi.Input<String> waitingRoomId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPageHtml': ?customPageHtml,
      'description': ?description,
      'disableSessionRenewal': ?disableSessionRenewal,
      'eventEndTime': eventEndTime,
      'eventStartTime': eventStartTime,
      'name': name,
      'newUsersPerMinute': ?newUsersPerMinute,
      'prequeueStartTime': ?prequeueStartTime,
      'queueingMethod': ?queueingMethod,
      'sessionDuration': ?sessionDuration,
      'shuffleAtEventStart': ?shuffleAtEventStart,
      'suspended': ?suspended,
      'totalActiveUsers': ?totalActiveUsers,
      'turnstileAction': ?turnstileAction,
      'turnstileMode': ?turnstileMode,
      'waitingRoomId': waitingRoomId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPageHtml: pulumi.decodeOptionalInput(
        map['customPageHtml'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableSessionRenewal: pulumi.decodeOptionalInput(
        map['disableSessionRenewal'],
        pulumi.decodeBool,
      ),
      eventEndTime: pulumi.decodeInput(
        map['eventEndTime'],
        pulumi.decodeString,
      ),
      eventStartTime: pulumi.decodeInput(
        map['eventStartTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      newUsersPerMinute: pulumi.decodeOptionalInput(
        map['newUsersPerMinute'],
        pulumi.decodeInt,
      ),
      prequeueStartTime: pulumi.decodeOptionalInput(
        map['prequeueStartTime'],
        pulumi.decodeString,
      ),
      queueingMethod: pulumi.decodeOptionalInput(
        map['queueingMethod'],
        pulumi.decodeString,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeInt,
      ),
      shuffleAtEventStart: pulumi.decodeOptionalInput(
        map['shuffleAtEventStart'],
        pulumi.decodeBool,
      ),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
      totalActiveUsers: pulumi.decodeOptionalInput(
        map['totalActiveUsers'],
        pulumi.decodeInt,
      ),
      turnstileAction: pulumi.decodeOptionalInput(
        map['turnstileAction'],
        pulumi.decodeString,
      ),
      turnstileMode: pulumi.decodeOptionalInput(
        map['turnstileMode'],
        pulumi.decodeString,
      ),
      waitingRoomId: pulumi.decodeInput(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
