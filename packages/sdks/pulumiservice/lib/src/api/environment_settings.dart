import 'package:pulumi/pulumi.dart' as pulumi;
import 'environment_settings_args.dart';

/// Updates settings for a Pulumi ESC environment using a partial update (patch) approach. Supports toggling deletion protection via the deletionProtected field. When deletionProtected is set to true, the environment cannot be deleted until the setting is explicitly disabled. secretRotation.servicePrincipal selects the service principal the environment's secret rotations run as, for organizations whose rotations can run as one. Only the fields included in the request body are modified; omitted fields retain their current values.
class EnvironmentSettings extends pulumi.CustomResource {
  /// Whether the environment is protected from deletion.
  late final pulumi.Output<bool> deletionProtected;
  /// The settings of the environment's secret rotations. Present only for organizations whose scheduled rotations can run as a service principal.
  late final pulumi.Output<dynamic> secretRotation;

  /// Creates a new [EnvironmentSettings].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [EnvironmentSettings]. {@macro pulumi_api_esc_environment_settings_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  EnvironmentSettings(
    String name, {
    EnvironmentSettingsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'pulumiservice:api/esc:EnvironmentSettings',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          options ?? pulumi.CustomResourceOptions(),
          additionalSecretOutputs: const ['secretRotation'],
        ) {
    deletionProtected = registerOutput<bool>('deletionProtected');
    secretRotation = registerOutput<dynamic>('secretRotation', isSecret: true);
  }

  /// Creates a typed reference to an existing [EnvironmentSettings] resource.
  EnvironmentSettings.reference(String urn)
    : super(
        'pulumiservice:api/esc:EnvironmentSettings',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
          additionalSecretOutputs: const ['secretRotation'],
        isResourceReference: true,
      ) {
    deletionProtected = registerOutput<bool>('deletionProtected');
    secretRotation = registerOutput<dynamic>('secretRotation', isSecret: true);
  }
}
