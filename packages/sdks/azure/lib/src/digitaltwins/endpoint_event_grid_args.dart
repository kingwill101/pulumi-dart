// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_digitaltwins_endpoint_event_grid_endpoint_event_grid_args_doc}
/// The set of arguments for EndpointEventGrid.
/// {@endtemplate}
/// {@macro pulumi_digitaltwins_endpoint_event_grid_endpoint_event_grid_args_doc}
class const EndpointEventGridArgs({
  /// The storage secret of the dead-lettering, whose format is `https://&lt;storageAccountname&gt;.blob.core.windows.net/&lt;containerName&gt;?&lt;SASToken&gt;`. When an endpoint can't deliver an event within a certain time period or after trying to deliver the event a certain number of times, it can send the undelivered event to a storage account.
  final pulumi.Input<String?>? deadLetterStorageSecret,

  /// The resource ID of the Digital Twins Instance. Changing this forces a new Digital Twins Eventgrid Endpoint to be created.
  required final pulumi.Input<String> digitalTwinsId,

  /// The endpoint of the Event Grid Topic.
  required final pulumi.Input<String> eventgridTopicEndpoint,

  /// The primary access key of the Event Grid Topic.
  required final pulumi.Input<String> eventgridTopicPrimaryAccessKey,

  /// The secondary access key of the Event Grid Topic.
  required final pulumi.Input<String> eventgridTopicSecondaryAccessKey,

  /// The name which should be used for this Digital Twins Eventgrid Endpoint. Changing this forces a new Digital Twins Eventgrid Endpoint to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadLetterStorageSecret': ?deadLetterStorageSecret,
      'digitalTwinsId': digitalTwinsId,
      'eventgridTopicEndpoint': eventgridTopicEndpoint,
      'eventgridTopicPrimaryAccessKey': eventgridTopicPrimaryAccessKey,
      'eventgridTopicSecondaryAccessKey': eventgridTopicSecondaryAccessKey,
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
      eventgridTopicEndpoint: pulumi.decodeInput(
        map['eventgridTopicEndpoint'],
        pulumi.decodeString,
      ),
      eventgridTopicPrimaryAccessKey: pulumi.decodeInput(
        map['eventgridTopicPrimaryAccessKey'],
        pulumi.decodeString,
      ),
      eventgridTopicSecondaryAccessKey: pulumi.decodeInput(
        map['eventgridTopicSecondaryAccessKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
