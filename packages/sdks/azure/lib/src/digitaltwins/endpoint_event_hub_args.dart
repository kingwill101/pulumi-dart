// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_endpoint_event_hub_endpoint_event_hub_args_doc}
/// The set of arguments for EndpointEventHub.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_endpoint_event_hub_endpoint_event_hub_args_doc}
class const EndpointEventHubArgs({
  /// The storage secret of the dead-lettering, whose format is `https://&lt;storageAccountname&gt;.blob.core.windows.net/&lt;containerName&gt;?&lt;SASToken&gt;`. When an endpoint can't deliver an event within a certain time period or after trying to deliver the event a certain number of times, it can send the undelivered event to a storage account.
  final pulumi.Input<String?>? deadLetterStorageSecret,

  /// The resource ID of the Digital Twins Instance. Changing this forces a new Digital Twins Event Hub Endpoint to be created.
  required final pulumi.Input<String> digitalTwinsId,

  /// The primary connection string of the Event Hub Authorization Rule with a minimum of `send` permission.
  required final pulumi.Input<String> eventhubPrimaryConnectionString,

  /// The secondary connection string of the Event Hub Authorization Rule with a minimum of `send` permission.
  required final pulumi.Input<String> eventhubSecondaryConnectionString,

  /// The name which should be used for this Digital Twins Event Hub Endpoint. Changing this forces a new Digital Twins Event Hub Endpoint to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterStorageSecret': ?deadLetterStorageSecret,
      'digitalTwinsId': digitalTwinsId,
      'eventhubPrimaryConnectionString': eventhubPrimaryConnectionString,
      'eventhubSecondaryConnectionString': eventhubSecondaryConnectionString,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadLetterStorageSecret: pulumi.decodeOptionalInput(
        map['deadLetterStorageSecret'],
        pulumi.decodeString,
      ),
      digitalTwinsId: pulumi.decodeInput(
        map['digitalTwinsId'],
        pulumi.decodeString,
      ),
      eventhubPrimaryConnectionString: pulumi.decodeInput(
        map['eventhubPrimaryConnectionString'],
        pulumi.decodeString,
      ),
      eventhubSecondaryConnectionString: pulumi.decodeInput(
        map['eventhubSecondaryConnectionString'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
