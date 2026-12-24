// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_endpoint_response.dart';

class const NotificationRegistrationPropertiesResponse({
  /// The included events.
  final pulumi.Input<List<String>?>? includedEvents,

  /// The message scope.
  final pulumi.Input<String?>? messageScope,

  /// The notification endpoints.
  final pulumi.Input<List<NotificationEndpointResponse>?>?
  notificationEndpoints,

  /// The notification mode.
  final pulumi.Input<String?>? notificationMode,

  /// The provisioned state of the resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includedEvents': ?includedEvents,
      'messageScope': ?messageScope,
      'notificationEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NotificationEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            notificationEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NotificationEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationMode': ?notificationMode,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedEvents: pulumi.decodeOptionalInput(
        map['includedEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      messageScope: pulumi.decodeOptionalInput(
        map['messageScope'],
        pulumi.decodeString,
      ),
      notificationEndpoints: pulumi.decodeOptionalInput(
        map['notificationEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationEndpointResponse.fromMap,
        ),
      ),
      notificationMode: pulumi.decodeOptionalInput(
        map['notificationMode'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
