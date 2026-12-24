import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_policysimulator_v1alpha_replay_config_response.dart';
import 'google_cloud_policysimulator_v1alpha_replay_results_summary_response.dart';
import 'organization_replay_policysimulator_v1alpha_args.dart';

/// Creates and starts a Replay using the given ReplayConfig.
/// Auto-naming is currently not supported for this resource.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class OrganizationReplayPolicysimulatorV1alpha extends pulumi.CustomResource {
  /// The configuration used for the `Replay`.
  late final pulumi.Output<
    GoogleCloudPolicysimulatorV1alphaReplayConfigResponse
  >
  config;
  late final pulumi.Output<String> location;

  /// The resource name of the `Replay`, which has the following format: `{projects|folders|organizations}/{resource-id}/locations/global/replays/{replay-id}`, where `{resource-id}` is the ID of the project, folder, or organization that owns the Replay. Example: `projects/my-example-project/locations/global/replays/506a5f7f-38ce-4d7d-8e03-479ce1833c36`
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> organizationId;

  /// Summary statistics about the replayed log entries.
  late final pulumi.Output<
    GoogleCloudPolicysimulatorV1alphaReplayResultsSummaryResponse
  >
  resultsSummary;

  /// The current state of the `Replay`.
  late final pulumi.Output<String> state;

  /// Creates a new [OrganizationReplayPolicysimulatorV1alpha].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationReplayPolicysimulatorV1alpha]. {@macro pulumi_policysimulator_v1alpha_organization_replay_policysimulator_v1alpha_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationReplayPolicysimulatorV1alpha(
    String name, {
    OrganizationReplayPolicysimulatorV1alphaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:policysimulator/v1alpha:OrganizationReplay',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'organizationId'],
         ).merge(options),
       ) {
    config =
        registerOutput<GoogleCloudPolicysimulatorV1alphaReplayConfigResponse>(
          'config',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1alphaReplayConfigResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    resultsSummary =
        registerOutput<
          GoogleCloudPolicysimulatorV1alphaReplayResultsSummaryResponse
        >(
          'resultsSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1alphaReplayResultsSummaryResponse
                .fromMap,
          ),
        );
    state = registerOutput<String>('state');
  }

  /// Creates a typed reference to an existing [OrganizationReplayPolicysimulatorV1alpha] resource.
  OrganizationReplayPolicysimulatorV1alpha.reference(String urn)
    : super(
        'google-native:policysimulator/v1alpha:OrganizationReplay',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    config =
        registerOutput<GoogleCloudPolicysimulatorV1alphaReplayConfigResponse>(
          'config',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1alphaReplayConfigResponse.fromMap,
          ),
        );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    resultsSummary =
        registerOutput<
          GoogleCloudPolicysimulatorV1alphaReplayResultsSummaryResponse
        >(
          'resultsSummary',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudPolicysimulatorV1alphaReplayResultsSummaryResponse
                .fromMap,
          ),
        );
    state = registerOutput<String>('state');
  }
}
