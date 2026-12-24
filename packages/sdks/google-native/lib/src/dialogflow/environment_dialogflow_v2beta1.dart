import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_dialogflow_v2beta1_args.dart';
import 'google_cloud_dialogflow_v2beta1_fulfillment_response.dart';
import 'google_cloud_dialogflow_v2beta1_text_to_speech_settings_response.dart';

/// Creates an agent environment.
/// Auto-naming is currently not supported for this resource.
class EnvironmentDialogflowV2beta1 extends pulumi.CustomResource {
  /// Optional. The agent version loaded into this environment. Supported formats: - `projects//agent/versions/` - `projects//locations//agent/versions/`
  late final pulumi.Output<String> agentVersion;

  /// Optional. The developer-provided description for this environment. The maximum length is 500 characters. If exceeded, the request is rejected.
  late final pulumi.Output<String> description;

  /// Required. The unique id of the new environment.
  late final pulumi.Output<String> environmentId;

  /// Optional. The fulfillment settings to use for this environment.
  late final pulumi.Output<GoogleCloudDialogflowV2beta1FulfillmentResponse>
  fulfillment;
  late final pulumi.Output<String> location;

  /// The unique identifier of this agent environment. Supported formats: - `projects//agent/environments/` - `projects//locations//agent/environments/`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// The state of this environment. This field is read-only, i.e., it cannot be set by create and update methods.
  late final pulumi.Output<String> state;

  /// Optional. Text to speech settings for this environment.
  late final pulumi.Output<
    GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse
  >
  textToSpeechSettings;

  /// The last update time of this environment. This field is read-only, i.e., it cannot be set by create and update methods.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [EnvironmentDialogflowV2beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EnvironmentDialogflowV2beta1]. {@macro pulumi_dialogflow_v2beta1_environment_dialogflow_v2beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EnvironmentDialogflowV2beta1(
    String name, {
    EnvironmentDialogflowV2beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:dialogflow/v2beta1:Environment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['environmentId', 'location', 'project'],
         ).merge(options),
       ) {
    agentVersion = registerOutput<String>('agentVersion');
    description = registerOutput<String>('description');
    environmentId = registerOutput<String>('environmentId');
    fulfillment =
        registerOutput<GoogleCloudDialogflowV2beta1FulfillmentResponse>(
          'fulfillment',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1FulfillmentResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    textToSpeechSettings =
        registerOutput<
          GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse
        >(
          'textToSpeechSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse.fromMap,
          ),
        );
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [EnvironmentDialogflowV2beta1] resource.
  EnvironmentDialogflowV2beta1.reference(String urn)
    : super(
        'google-native:dialogflow/v2beta1:Environment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    agentVersion = registerOutput<String>('agentVersion');
    description = registerOutput<String>('description');
    environmentId = registerOutput<String>('environmentId');
    fulfillment =
        registerOutput<GoogleCloudDialogflowV2beta1FulfillmentResponse>(
          'fulfillment',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1FulfillmentResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    textToSpeechSettings =
        registerOutput<
          GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse
        >(
          'textToSpeechSettings',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDialogflowV2beta1TextToSpeechSettingsResponse.fromMap,
          ),
        );
    updateTime = registerOutput<String>('updateTime');
  }
}
