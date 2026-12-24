// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupEventHubReceiver({
  /// The name of the specific Event Hub queue.
  required final pulumi.Input<String> eventHubName,

  /// The namespace name of the Event Hub.
  required final pulumi.Input<String> eventHubNamespace,

  /// The name of the EventHub Receiver, must be unique within action group.
  required final pulumi.Input<String> name,

  /// The ID for the subscription containing this Event Hub. Default to the subscription ID of the Action Group.
  final pulumi.Input<String?>? subscriptionId,

  /// The Tenant ID for the subscription containing this Event Hub.
  final pulumi.Input<String?>? tenantId,

  /// Indicates whether to use common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventHubName': eventHubName,
      'eventHubNamespace': eventHubNamespace,
      'name': name,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventHubName: pulumi.decodeInput(
        map['eventHubName'],
        pulumi.decodeString,
      ),
      eventHubNamespace: pulumi.decodeInput(
        map['eventHubNamespace'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
