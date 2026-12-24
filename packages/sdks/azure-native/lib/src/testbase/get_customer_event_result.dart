// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_event_receiver_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCustomerEvent.
class const GetCustomerEventResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of the event subscribed to.
  final String? eventName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The notification event receivers.
  final List<NotificationEventReceiverResponse>? receivers,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eventName': ?eventName,
      'id': ?id,
      'name': ?name,
      'receivers': ?switch (receivers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NotificationEventReceiverResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eventName: pulumi.decodeOptional(map['eventName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      receivers: pulumi.decodeOptional(
        map['receivers'],
        (value) => pulumi.decodeObjectList(
          value,
          NotificationEventReceiverResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
