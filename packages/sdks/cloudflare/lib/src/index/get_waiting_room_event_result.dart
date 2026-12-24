// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWaitingRoomEvent.
class const GetWaitingRoomEventResult({
  final String? createdOn,

  /// If set, the event will override the waiting room's `customPageHtml` property while it is active. If null, the event will inherit it.
  final String? customPageHtml,

  /// A note that you can use to add more details about the event.
  final String? description,

  /// If set, the event will override the waiting room's `disableSessionRenewal` property while it is active. If null, the event will inherit it.
  final bool? disableSessionRenewal,

  /// An ISO 8601 timestamp that marks the end of the event.
  final String? eventEndTime,
  final String? eventId,

  /// An ISO 8601 timestamp that marks the start of the event. At this time, queued users will be processed with the event's configuration. The start time must be at least one minute before `eventEndTime`.
  final String? eventStartTime,

  /// The ID of this resource.
  final String? id,
  final String? modifiedOn,

  /// A unique name to identify the event. Only alphanumeric characters, hyphens and underscores are allowed.
  final String? name,

  /// If set, the event will override the waiting room's `newUsersPerMinute` property while it is active. If null, the event will inherit it. This can only be set if the event's `totalActiveUsers` property is also set.
  final int? newUsersPerMinute,

  /// An ISO 8601 timestamp that marks when to begin queueing all users before the event starts. The prequeue must start at least five minutes before `eventStartTime`.
  final String? prequeueStartTime,

  /// If set, the event will override the waiting room's `queueingMethod` property while it is active. If null, the event will inherit it.
  final String? queueingMethod,

  /// If set, the event will override the waiting room's `sessionDuration` property while it is active. If null, the event will inherit it.
  final int? sessionDuration,

  /// If enabled, users in the prequeue will be shuffled randomly at the `eventStartTime`. Requires that `prequeueStartTime` is not null. This is useful for situations when many users will join the event prequeue at the same time and you want to shuffle them to ensure fairness. Naturally, it makes the most sense to enable this feature when the `queueingMethod` during the event respects ordering such as **fifo**, or else the shuffling may be unnecessary.
  final bool? shuffleAtEventStart,

  /// Suspends or allows an event. If set to `true`, the event is ignored and traffic will be handled based on the waiting room configuration.
  final bool? suspended,

  /// If set, the event will override the waiting room's `totalActiveUsers` property while it is active. If null, the event will inherit it. This can only be set if the event's `newUsersPerMinute` property is also set.
  final int? totalActiveUsers,

  /// If set, the event will override the waiting room's `turnstileAction` property while it is active. If null, the event will inherit it.
  /// Available values: "log", "infiniteQueue".
  final String? turnstileAction,

  /// If set, the event will override the waiting room's `turnstileMode` property while it is active. If null, the event will inherit it.
  /// Available values: "off", "invisible", "visible*non*interactive", "visibleManaged".
  final String? turnstileMode,
  final String? waitingRoomId,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'customPageHtml': ?customPageHtml,
      'description': ?description,
      'disableSessionRenewal': ?disableSessionRenewal,
      'eventEndTime': ?eventEndTime,
      'eventId': ?eventId,
      'eventStartTime': ?eventStartTime,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'newUsersPerMinute': ?newUsersPerMinute,
      'prequeueStartTime': ?prequeueStartTime,
      'queueingMethod': ?queueingMethod,
      'sessionDuration': ?sessionDuration,
      'shuffleAtEventStart': ?shuffleAtEventStart,
      'suspended': ?suspended,
      'totalActiveUsers': ?totalActiveUsers,
      'turnstileAction': ?turnstileAction,
      'turnstileMode': ?turnstileMode,
      'waitingRoomId': ?waitingRoomId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      customPageHtml: pulumi.decodeOptional(
        map['customPageHtml'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableSessionRenewal: pulumi.decodeOptional(
        map['disableSessionRenewal'],
        pulumi.decodeBool,
      ),
      eventEndTime: pulumi.decodeOptional(
        map['eventEndTime'],
        pulumi.decodeString,
      ),
      eventId: pulumi.decodeOptional(map['eventId'], pulumi.decodeString),
      eventStartTime: pulumi.decodeOptional(
        map['eventStartTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      newUsersPerMinute: pulumi.decodeOptional(
        map['newUsersPerMinute'],
        pulumi.decodeInt,
      ),
      prequeueStartTime: pulumi.decodeOptional(
        map['prequeueStartTime'],
        pulumi.decodeString,
      ),
      queueingMethod: pulumi.decodeOptional(
        map['queueingMethod'],
        pulumi.decodeString,
      ),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeInt,
      ),
      shuffleAtEventStart: pulumi.decodeOptional(
        map['shuffleAtEventStart'],
        pulumi.decodeBool,
      ),
      suspended: pulumi.decodeOptional(map['suspended'], pulumi.decodeBool),
      totalActiveUsers: pulumi.decodeOptional(
        map['totalActiveUsers'],
        pulumi.decodeInt,
      ),
      turnstileAction: pulumi.decodeOptional(
        map['turnstileAction'],
        pulumi.decodeString,
      ),
      turnstileMode: pulumi.decodeOptional(
        map['turnstileMode'],
        pulumi.decodeString,
      ),
      waitingRoomId: pulumi.decodeOptional(
        map['waitingRoomId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
