import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_entity_type_entity_response.dart';
import 'session_entity_type_dialogflow_v2beta1_args.dart';

/// Creates a session entity type. If the specified session entity type already exists, overrides the session entity type. This method doesn't work with Google Assistant integration. Contact Dialogflow support if you need to use session entities with Google Assistant integration.
/// Auto-naming is currently not supported for this resource.
class SessionEntityTypeDialogflowV2beta1 extends pulumi.CustomResource {
  /// The collection of entities associated with this session entity type.
  late final pulumi.Output<
    List<GoogleCloudDialogflowV2beta1EntityTypeEntityResponse>
  >
  entities;

  /// Indicates whether the additional data should override or supplement the custom entity type definition.
  late final pulumi.Output<String> entityOverrideMode;
  late final pulumi.Output<String> environmentId;
  late final pulumi.Output<String> location;

  /// The unique identifier of this session entity type. Supported formats: - `projects//agent/sessions//entityTypes/` - `projects//locations//agent/sessions//entityTypes/` - `projects//agent/environments//users//sessions//entityTypes/` - `projects//locations//agent/environments/ /users//sessions//entityTypes/` If `Location ID` is not specified we assume default 'us' location. If `Environment ID` is not specified, we assume default 'draft' environment. If `User ID` is not specified, we assume default '-' user. `` must be the display name of an existing entity type in the same agent that will be overridden or supplemented.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;
  late final pulumi.Output<String> sessionId;
  late final pulumi.Output<String> userId;

  /// Creates a new [SessionEntityTypeDialogflowV2beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SessionEntityTypeDialogflowV2beta1]. {@macro pulumi_dialogflow_v2beta1_session_entity_type_dialogflow_v2beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SessionEntityTypeDialogflowV2beta1(
    String name, {
    SessionEntityTypeDialogflowV2beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:dialogflow/v2beta1:SessionEntityType',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'environmentId',
             'location',
             'project',
             'sessionId',
             'userId',
           ],
         ).merge(options),
       ) {
    entities =
        registerOutput<
          List<GoogleCloudDialogflowV2beta1EntityTypeEntityResponse>
        >(
          'entities',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleCloudDialogflowV2beta1EntityTypeEntityResponse.fromMap,
            ),
          ),
        );
    entityOverrideMode = registerOutput<String>('entityOverrideMode');
    environmentId = registerOutput<String>('environmentId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    sessionId = registerOutput<String>('sessionId');
    userId = registerOutput<String>('userId');
  }

  /// Creates a typed reference to an existing [SessionEntityTypeDialogflowV2beta1] resource.
  SessionEntityTypeDialogflowV2beta1.reference(String urn)
    : super(
        'google-native:dialogflow/v2beta1:SessionEntityType',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    entities =
        registerOutput<
          List<GoogleCloudDialogflowV2beta1EntityTypeEntityResponse>
        >(
          'entities',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleCloudDialogflowV2beta1EntityTypeEntityResponse.fromMap,
            ),
          ),
        );
    entityOverrideMode = registerOutput<String>('entityOverrideMode');
    environmentId = registerOutput<String>('environmentId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    sessionId = registerOutput<String>('sessionId');
    userId = registerOutput<String>('userId');
  }
}
