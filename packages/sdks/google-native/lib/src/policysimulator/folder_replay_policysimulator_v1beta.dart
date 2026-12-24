import 'package:pulumi/pulumi.dart' as pulumi;

import 'folder_replay_policysimulator_v1beta_args.dart';
import 'google_cloud_policysimulator_v1beta_replay_config_response.dart';
import 'google_cloud_policysimulator_v1beta_replay_results_summary_response.dart';

/// Creates and starts a Replay using the given ReplayConfig.
/// Auto-naming is currently not supported for this resource.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class FolderReplayPolicysimulatorV1beta extends pulumi.CustomResource {
  /// The configuration used for the `Replay`.
  late final pulumi.Output<GoogleCloudPolicysimulatorV1betaReplayConfigResponse>
  config;
  late final pulumi.Output<String> folderId;
  late final pulumi.Output<String> location;

  /// The resource name of the `Replay`, which has the following format: `{projects|folders|organizations}/{resource-id}/locations/global/replays/{replay-id}`, where `{resource-id}` is the ID of the project, folder, or organization that owns the Replay. Example: `projects/my-example-project/locations/global/replays/506a5f7f-38ce-4d7d-8e03-479ce1833c36`
  late final pulumi.Output<String> name;

  /// Summary statistics about the replayed log entries.
  late final pulumi.Output<
    GoogleCloudPolicysimulatorV1betaReplayResultsSummaryResponse
  >
  resultsSummary;

  /// The current state of the `Replay`.
  late final pulumi.Output<String> state;

  /// Creates a new [FolderReplayPolicysimulatorV1beta].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FolderReplayPolicysimulatorV1beta]. {@macro pulumi_policysimulator_v1beta_folder_replay_policysimulator_v1beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FolderReplayPolicysimulatorV1beta(
    String name, {
    FolderReplayPolicysimulatorV1betaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:policysimulator/v1beta:FolderReplay',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['folderId', 'location'],
         ).merge(options),
       ) {
    config =
        registerOutput<GoogleCloudPolicysimulatorV1betaReplayConfigResponse>(
          'config',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1betaReplayConfigResponse.fromMap,
          ),
        );
    folderId = registerOutput<String>('folderId');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    resultsSummary =
        registerOutput<
          GoogleCloudPolicysimulatorV1betaReplayResultsSummaryResponse
        >(
          'resultsSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1betaReplayResultsSummaryResponse
                .fromMap,
          ),
        );
    state = registerOutput<String>('state');
  }

  /// Creates a typed reference to an existing [FolderReplayPolicysimulatorV1beta] resource.
  FolderReplayPolicysimulatorV1beta.reference(String urn)
    : super(
        'google-native:policysimulator/v1beta:FolderReplay',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    config =
        registerOutput<GoogleCloudPolicysimulatorV1betaReplayConfigResponse>(
          'config',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1betaReplayConfigResponse.fromMap,
          ),
        );
    folderId = registerOutput<String>('folderId');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    resultsSummary =
        registerOutput<
          GoogleCloudPolicysimulatorV1betaReplayResultsSummaryResponse
        >(
          'resultsSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1betaReplayResultsSummaryResponse
                .fromMap,
          ),
        );
    state = registerOutput<String>('state');
  }
}
