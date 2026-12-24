import 'package:pulumi/pulumi.dart' as pulumi;

import 'sfdc_channel_args.dart';

/// Creates an sfdc channel record. Store the sfdc channel in Spanner. Returns the sfdc channel.
/// Auto-naming is currently not supported for this resource.
class SfdcChannel extends pulumi.CustomResource {
  /// The Channel topic defined by salesforce once an channel is opened
  late final pulumi.Output<String> channelTopic;

  /// Time when the channel is created
  late final pulumi.Output<String> createTime;

  /// Time when the channel was deleted. Empty if not deleted.
  late final pulumi.Output<String> deleteTime;

  /// The description for this channel
  late final pulumi.Output<String> description;

  /// Client level unique name/alias to easily reference a channel.
  late final pulumi.Output<String> displayName;

  /// Indicated if a channel has any active integrations referencing it. Set to false when the channel is created, and set to true if there is any integration published with the channel configured in it.
  late final pulumi.Output<bool> isActive;

  /// Last sfdc messsage replay id for channel
  late final pulumi.Output<String> lastReplayId;
  late final pulumi.Output<String> location;

  /// Resource name of the SFDC channel projects/{project}/locations/{location}/sfdcInstances/{sfdc_instance}/sfdcChannels/{sfdc_channel}.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> productId;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> sfdcInstanceId;

  /// Time when the channel was last updated
  late final pulumi.Output<String> updateTime;

  /// Creates a new [SfdcChannel].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SfdcChannel]. {@macro pulumi_integrations_v1alpha_sfdc_channel_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SfdcChannel(
    String name, {
    SfdcChannelArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:integrations/v1alpha:SfdcChannel',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'location',
             'productId',
             'project',
             'sfdcInstanceId',
           ],
         ).merge(options),
       ) {
    channelTopic = registerOutput<String>('channelTopic');
    createTime = registerOutput<String>('createTime');
    deleteTime = registerOutput<String>('deleteTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    isActive = registerOutput<bool>('isActive');
    lastReplayId = registerOutput<String>('lastReplayId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    sfdcInstanceId = registerOutput<String>('sfdcInstanceId');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [SfdcChannel] resource.
  SfdcChannel.reference(String urn)
    : super(
        'google-native:integrations/v1alpha:SfdcChannel',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    channelTopic = registerOutput<String>('channelTopic');
    createTime = registerOutput<String>('createTime');
    deleteTime = registerOutput<String>('deleteTime');
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    isActive = registerOutput<bool>('isActive');
    lastReplayId = registerOutput<String>('lastReplayId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    sfdcInstanceId = registerOutput<String>('sfdcInstanceId');
    updateTime = registerOutput<String>('updateTime');
  }
}
