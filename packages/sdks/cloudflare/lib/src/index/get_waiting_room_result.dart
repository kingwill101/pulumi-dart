// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_waiting_room_additional_route.dart';
import 'get_waiting_room_cookie_attributes.dart';

/// Result data returned by getWaitingRoom.
class const GetWaitingRoomResult({
  /// Only available for the Waiting Room Advanced subscription. Additional hostname and path combinations to which this waiting room will be applied. There is an implied wildcard at the end of the path. The hostname and path combination must be unique to this and all other waiting rooms.
  final List<GetWaitingRoomAdditionalRoute>? additionalRoutes,

  /// Configures cookie attributes for the waiting room cookie. This encrypted cookie stores a user's status in the waiting room, such as queue position.
  final GetWaitingRoomCookieAttributes? cookieAttributes,

  /// Appends a '_' + a custom suffix to the end of Cloudflare Waiting Room's cookie name(_*cf*waitingroom). If `cookieSuffix` is "abcd", the cookie name will be `__cf_waitingroom_abcd`. This field is required if using `additionalRoutes`.
  final String? cookieSuffix,
  final String? createdOn,

  /// Only available for the Waiting Room Advanced subscription. This is a template html file that will be rendered at the edge. If no custom*page*html is provided, the default waiting room will be used. The template is based on mustache ( https://mustache.github.io/ ). There are several variables that are evaluated by the Cloudflare edge:
  final String? customPageHtml,
  final String? defaultTemplateLanguage,
  final String? description,
  final bool? disableSessionRenewal,
  final List<String>? enabledOriginCommands,
  final String? host,
  final String? id,
  final bool? jsonResponseEnabled,
  final String? modifiedOn,
  final String? name,
  final int? newUsersPerMinute,
  final String? nextEventPrequeueStartTime,
  final String? nextEventStartTime,
  final String? path,
  final bool? queueAll,
  final String? queueingMethod,
  final int? queueingStatusCode,
  final int? sessionDuration,
  final bool? suspended,
  final int? totalActiveUsers,
  final String? turnstileAction,
  final String? turnstileMode,
  final String? waitingRoomId,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalRoutes': ?switch (additionalRoutes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWaitingRoomAdditionalRoute,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cookieAttributes': ?cookieAttributes?.toMap(),
      'cookieSuffix': ?cookieSuffix,
      'createdOn': ?createdOn,
      'customPageHtml': ?customPageHtml,
      'defaultTemplateLanguage': ?defaultTemplateLanguage,
      'description': ?description,
      'disableSessionRenewal': ?disableSessionRenewal,
      'enabledOriginCommands': ?enabledOriginCommands,
      'host': ?host,
      'id': ?id,
      'jsonResponseEnabled': ?jsonResponseEnabled,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'newUsersPerMinute': ?newUsersPerMinute,
      'nextEventPrequeueStartTime': ?nextEventPrequeueStartTime,
      'nextEventStartTime': ?nextEventStartTime,
      'path': ?path,
      'queueAll': ?queueAll,
      'queueingMethod': ?queueingMethod,
      'queueingStatusCode': ?queueingStatusCode,
      'sessionDuration': ?sessionDuration,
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
      additionalRoutes: pulumi.decodeOptional(
        map['additionalRoutes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWaitingRoomAdditionalRoute.fromMap,
        ),
      ),
      cookieAttributes: pulumi.decodeNullableObject(
        map['cookieAttributes'],
        GetWaitingRoomCookieAttributes.fromMap,
      ),
      cookieSuffix: pulumi.decodeOptional(
        map['cookieSuffix'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      customPageHtml: pulumi.decodeOptional(
        map['customPageHtml'],
        pulumi.decodeString,
      ),
      defaultTemplateLanguage: pulumi.decodeOptional(
        map['defaultTemplateLanguage'],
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
      enabledOriginCommands: pulumi.decodeOptional(
        map['enabledOriginCommands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jsonResponseEnabled: pulumi.decodeOptional(
        map['jsonResponseEnabled'],
        pulumi.decodeBool,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      newUsersPerMinute: pulumi.decodeOptional(
        map['newUsersPerMinute'],
        pulumi.decodeInt,
      ),
      nextEventPrequeueStartTime: pulumi.decodeOptional(
        map['nextEventPrequeueStartTime'],
        pulumi.decodeString,
      ),
      nextEventStartTime: pulumi.decodeOptional(
        map['nextEventStartTime'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      queueAll: pulumi.decodeOptional(map['queueAll'], pulumi.decodeBool),
      queueingMethod: pulumi.decodeOptional(
        map['queueingMethod'],
        pulumi.decodeString,
      ),
      queueingStatusCode: pulumi.decodeOptional(
        map['queueingStatusCode'],
        pulumi.decodeInt,
      ),
      sessionDuration: pulumi.decodeOptional(
        map['sessionDuration'],
        pulumi.decodeInt,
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
