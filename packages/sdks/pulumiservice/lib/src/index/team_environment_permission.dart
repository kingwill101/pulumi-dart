import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_permission.dart';
import 'team_environment_permission_args.dart';

/// A permission for a team to use an environment.
///
/// ## Import
///
/// This resource can be imported using its `id`, which has the format `{organization}/{team}/{project}+{environment}`, e.g.,
///
/// ```sh
///  $ pulumi import pulumiservice:index:TeamEnvironmentPermission my-team-environment-permission my-org/my-team/my-project+my-environment
/// ```
///
/// The project and environment are joined with `+`, not `/`. The legacy format `{organization}/{team}/{environment}` is also accepted, and uses the `default` project.
class TeamEnvironmentPermission extends pulumi.CustomResource {
  /// Environment name.
  late final pulumi.Output<String> environment;

  /// The maximum duration for which members of this team may open the environment.
  late final pulumi.Output<String?> maxOpenDuration;

  /// Organization name.
  late final pulumi.Output<String> organization;

  /// Which permission level to grant to the specified team.
  late final pulumi.Output<EnvironmentPermission> permission;

  /// Project name.
  late final pulumi.Output<String> project;

  /// Team name.
  late final pulumi.Output<String> team;

  /// Creates a new [TeamEnvironmentPermission].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [TeamEnvironmentPermission]. {@macro pulumi_index_team_environment_permission_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  TeamEnvironmentPermission(
    String name, {
    TeamEnvironmentPermissionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'pulumiservice:index:TeamEnvironmentPermission',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           replaceOnChanges: [
             'environment',
             'maxOpenDuration',
             'organization',
             'permission',
             'project',
             'team',
           ],
         ).merge(options),
       ) {
    environment = registerOutput<String>('environment');
    maxOpenDuration = registerOutput<String?>('maxOpenDuration');
    organization = registerOutput<String>('organization');
    permission = registerOutput<EnvironmentPermission>(
      'permission',
      decoder: (raw) =>
          pulumi.decodeEnumOptional(raw, EnvironmentPermission.fromValue),
    );
    project = registerOutput<String>('project');
    team = registerOutput<String>('team');
  }

  /// Creates a typed reference to an existing [TeamEnvironmentPermission] resource.
  TeamEnvironmentPermission.reference(String urn)
    : super(
        'pulumiservice:index:TeamEnvironmentPermission',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    environment = registerOutput<String>('environment');
    maxOpenDuration = registerOutput<String?>('maxOpenDuration');
    organization = registerOutput<String>('organization');
    permission = registerOutput<EnvironmentPermission>(
      'permission',
      decoder: (raw) =>
          pulumi.decodeEnumOptional(raw, EnvironmentPermission.fromValue),
    );
    project = registerOutput<String>('project');
    team = registerOutput<String>('team');
  }
}
