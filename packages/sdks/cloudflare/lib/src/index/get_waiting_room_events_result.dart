// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWaitingRoomEventsResult({
  required final pulumi.Input<String> createdOn,

  /// If set, the event will override the waiting room's `customPageHtml` property while it is active. If null, the event will inherit it.
  required final pulumi.Input<String> customPageHtml,

  /// A note that you can use to add more details about the event.
  required final pulumi.Input<String> description,

  /// If set, the event will override the waiting room's `disableSessionRenewal` property while it is active. If null, the event will inherit it.
  required final pulumi.Input<bool> disableSessionRenewal,

  /// An ISO 8601 timestamp that marks the end of the event.
  required final pulumi.Input<String> eventEndTime,

  /// An ISO 8601 timestamp that marks the start of the event. At this time, queued users will be processed with the event's configuration. The start time must be at least one minute before `eventEndTime`.
  required final pulumi.Input<String> eventStartTime,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> modifiedOn,

  /// A unique name to identify the event. Only alphanumeric characters, hyphens and underscores are allowed.
  required final pulumi.Input<String> name,

  /// If set, the event will override the waiting room's `newUsersPerMinute` property while it is active. If null, the event will inherit it. This can only be set if the event's `totalActiveUsers` property is also set.
  required final pulumi.Input<int> newUsersPerMinute,

  /// An ISO 8601 timestamp that marks when to begin queueing all users before the event starts. The prequeue must start at least five minutes before `eventStartTime`.
  required final pulumi.Input<String> prequeueStartTime,

  /// If set, the event will override the waiting room's `queueingMethod` property while it is active. If null, the event will inherit it.
  required final pulumi.Input<String> queueingMethod,

  /// If set, the event will override the waiting room's `sessionDuration` property while it is active. If null, the event will inherit it.
  required final pulumi.Input<int> sessionDuration,

  /// If enabled, users in the prequeue will be shuffled randomly at the `eventStartTime`. Requires that `prequeueStartTime` is not null. This is useful for situations when many users will join the event prequeue at the same time and you want to shuffle them to ensure fairness. Naturally, it makes the most sense to enable this feature when the `queueingMethod` during the event respects ordering such as **fifo**, or else the shuffling may be unnecessary.
  required final pulumi.Input<bool> shuffleAtEventStart,

  /// Suspends or allows an event. If set to `true`, the event is ignored and traffic will be handled based on the waiting room configuration.
  required final pulumi.Input<bool> suspended,

  /// If set, the event will override the waiting room's `totalActiveUsers` property while it is active. If null, the event will inherit it. This can only be set if the event's `newUsersPerMinute` property is also set.
  required final pulumi.Input<int> totalActiveUsers,

  /// If set, the event will override the waiting room's `turnstileAction` property while it is active. If null, the event will inherit it.
  /// Available values: "log", "infiniteQueue".
  required final pulumi.Input<String> turnstileAction,

  /// If set, the event will override the waiting room's `turnstileMode` property while it is active. If null, the event will inherit it.
  /// Available values: "off", "invisible", "visible*non*interactive", "visibleManaged".
  required final pulumi.Input<String> turnstileMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'customPageHtml': customPageHtml,
      'description': description,
      'disableSessionRenewal': disableSessionRenewal,
      'eventEndTime': eventEndTime,
      'eventStartTime': eventStartTime,
      'id': id,
      'modifiedOn': modifiedOn,
      'name': name,
      'newUsersPerMinute': newUsersPerMinute,
      'prequeueStartTime': prequeueStartTime,
      'queueingMethod': queueingMethod,
      'sessionDuration': sessionDuration,
      'shuffleAtEventStart': shuffleAtEventStart,
      'suspended': suspended,
      'totalActiveUsers': totalActiveUsers,
      'turnstileAction': turnstileAction,
      'turnstileMode': turnstileMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      customPageHtml: pulumi.decodeInput(
        map['customPageHtml'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disableSessionRenewal: pulumi.decodeInput(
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      newUsersPerMinute: pulumi.decodeInput(
        map['newUsersPerMinute'],
        pulumi.decodeInt,
      ),
      prequeueStartTime: pulumi.decodeInput(
        map['prequeueStartTime'],
        pulumi.decodeString,
      ),
      queueingMethod: pulumi.decodeInput(
        map['queueingMethod'],
        pulumi.decodeString,
      ),
      sessionDuration: pulumi.decodeInput(
        map['sessionDuration'],
        pulumi.decodeInt,
      ),
      shuffleAtEventStart: pulumi.decodeInput(
        map['shuffleAtEventStart'],
        pulumi.decodeBool,
      ),
      suspended: pulumi.decodeInput(map['suspended'], pulumi.decodeBool),
      totalActiveUsers: pulumi.decodeInput(
        map['totalActiveUsers'],
        pulumi.decodeInt,
      ),
      turnstileAction: pulumi.decodeInput(
        map['turnstileAction'],
        pulumi.decodeString,
      ),
      turnstileMode: pulumi.decodeInput(
        map['turnstileMode'],
        pulumi.decodeString,
      ),
    );
  }
}
