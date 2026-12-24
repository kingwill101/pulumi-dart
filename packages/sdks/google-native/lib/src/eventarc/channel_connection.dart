import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_connection_args.dart';

/// Create a new ChannelConnection in a particular project and location.
class ChannelConnection extends pulumi.CustomResource {
  /// Input only. Activation token for the channel. The token will be used during the creation of ChannelConnection to bind the channel with the provider project. This field will not be stored in the provider resource.
  late final pulumi.Output<String> activationToken;

  /// The name of the connected subscriber Channel. This is a weak reference to avoid cross project and cross accounts references. This must be in `projects/{project}/location/{location}/channels/{channel_id}` format.
  late final pulumi.Output<String> channel;

  /// Required. The user-provided ID to be assigned to the channel connection.
  late final pulumi.Output<String> channelConnectionId;

  /// The creation time.
  late final pulumi.Output<String> createTime;
  late final pulumi.Output<String> location;

  /// The name of the connection.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Server assigned ID of the resource. The server guarantees uniqueness and immutability until deleted.
  late final pulumi.Output<String> uid;

  /// The last-modified time.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [ChannelConnection].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ChannelConnection]. {@macro pulumi_eventarc_v1_channel_connection_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ChannelConnection(
    String name, {
    ChannelConnectionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:eventarc/v1:ChannelConnection',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['channelConnectionId', 'location', 'project'],
         ).merge(options),
       ) {
    activationToken = registerOutput<String>('activationToken');
    channel = registerOutput<String>('channel');
    channelConnectionId = registerOutput<String>('channelConnectionId');
    createTime = registerOutput<String>('createTime');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [ChannelConnection] resource.
  ChannelConnection.reference(String urn)
    : super(
        'google-native:eventarc/v1:ChannelConnection',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    activationToken = registerOutput<String>('activationToken');
    channel = registerOutput<String>('channel');
    channelConnectionId = registerOutput<String>('channelConnectionId');
    createTime = registerOutput<String>('createTime');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    uid = registerOutput<String>('uid');
    updateTime = registerOutput<String>('updateTime');
  }
}
