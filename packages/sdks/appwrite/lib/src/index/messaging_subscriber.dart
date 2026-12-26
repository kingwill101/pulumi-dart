import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_subscriber_args.dart';
import 'messaging_subscriber_state.dart';

class MessagingSubscriber extends pulumi.CustomResource {
  /// The subscriber creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The subscriber ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> messagingSubscriberId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The ID of the target to subscribe: an appwrite_auth_user_target, or a target Appwrite created for a user's email address or phone number. Changing this forces a new resource to be created.
  late final pulumi.Output<String> targetId;

  /// The topic ID to subscribe to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> topicId;

  /// The subscriber last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [MessagingSubscriber].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MessagingSubscriber]. {@macro pulumi_index_messaging_subscriber_messaging_subscriber_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MessagingSubscriber(
    String name, {
    MessagingSubscriberArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingSubscriber:MessagingSubscriber',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    messagingSubscriberId = registerOutput<String>('messagingSubscriberId');
    projectId = registerOutput<String>('projectId');
    targetId = registerOutput<String>('targetId');
    topicId = registerOutput<String>('topicId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [MessagingSubscriber] resource's state with the given [name] and [id].
  static MessagingSubscriber get(
    String name,
    pulumi.Input<String> id, {
    MessagingSubscriberState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return MessagingSubscriber._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  MessagingSubscriber._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingSubscriber:MessagingSubscriber',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    messagingSubscriberId = registerOutput<String>('messagingSubscriberId');
    projectId = registerOutput<String>('projectId');
    targetId = registerOutput<String>('targetId');
    topicId = registerOutput<String>('topicId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [MessagingSubscriber] resource.
  MessagingSubscriber.reference(String urn)
    : super(
        'appwrite:index/messagingSubscriber:MessagingSubscriber',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    messagingSubscriberId = registerOutput<String>('messagingSubscriberId');
    projectId = registerOutput<String>('projectId');
    targetId = registerOutput<String>('targetId');
    topicId = registerOutput<String>('topicId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
