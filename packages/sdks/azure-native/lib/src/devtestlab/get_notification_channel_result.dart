// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNotificationChannel.
class const GetNotificationChannelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the notification channel.
  final String? createdDate,

  /// Description of notification.
  final String? description,

  /// The email recipient to send notifications to (can be a list of semi-colon separated email addresses).
  final String? emailRecipient,

  /// The list of event for which this notification is enabled.
  final List<EventResponse>? events,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The locale to use when sending a notification (fallback for unsupported languages is EN).
  final String? notificationLocale,

  /// The provisioning status of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The unique immutable identifier of a resource (Guid).
  final String? uniqueIdentifier,

  /// The webhook URL to send notifications to.
  final String? webHookUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdDate': ?createdDate,
      'description': ?description,
      'emailRecipient': ?emailRecipient,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EventResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'notificationLocale': ?notificationLocale,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uniqueIdentifier': ?uniqueIdentifier,
      'webHookUrl': ?webHookUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      emailRecipient: pulumi.decodeOptional(
        map['emailRecipient'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeObjectList(value, EventResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationLocale: pulumi.decodeOptional(
        map['notificationLocale'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
      webHookUrl: pulumi.decodeOptional(map['webHookUrl'], pulumi.decodeString),
    );
  }
}
