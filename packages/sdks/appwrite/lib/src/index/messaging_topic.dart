import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_topic_args.dart';
import 'messaging_topic_state.dart';

class MessagingTopic extends pulumi.CustomResource {
  /// The topic creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The topic ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> messagingTopicId;

  /// The topic name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Subscribe permissions.
  late final pulumi.Output<List<String>> subscribes;

  /// The topic last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [MessagingTopic].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MessagingTopic]. {@macro pulumi_index_messaging_topic_messaging_topic_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MessagingTopic(
    String name, {
    MessagingTopicArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingTopic:MessagingTopic',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    messagingTopicId = registerOutput<String>('messagingTopicId');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    subscribes = registerOutput<List<String>>(
      'subscribes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [MessagingTopic] resource's state with the given [name] and [id].
  static MessagingTopic get(
    String name,
    pulumi.Input<String> id, {
    MessagingTopicState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return MessagingTopic._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  MessagingTopic._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingTopic:MessagingTopic',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    messagingTopicId = registerOutput<String>('messagingTopicId');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    subscribes = registerOutput<List<String>>(
      'subscribes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [MessagingTopic] resource.
  MessagingTopic.reference(String urn)
    : super(
        'appwrite:index/messagingTopic:MessagingTopic',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    messagingTopicId = registerOutput<String>('messagingTopicId');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    subscribes = registerOutput<List<String>>(
      'subscribes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
