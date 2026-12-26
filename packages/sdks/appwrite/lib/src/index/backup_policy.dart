import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_args.dart';
import 'backup_policy_state.dart';

class BackupPolicy extends pulumi.CustomResource {
  /// The backup policy ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> backupPolicyId;

  /// The policy creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Whether the policy is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The backup policy name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The resource ID to back up. Set to back up a single database instead of all databases.
  late final pulumi.Output<String?> resourceId;

  /// How many days to keep the backup before automatic deletion.
  late final pulumi.Output<int> retention;

  /// Backup schedule in CRON format.
  late final pulumi.Output<String> schedule;

  /// The services to back up. For example: databases.
  late final pulumi.Output<List<String>> services;

  /// The policy last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [BackupPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [BackupPolicy]. {@macro pulumi_index_backup_policy_backup_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  BackupPolicy(
    String name, {
    BackupPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/backupPolicy:BackupPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    backupPolicyId = registerOutput<String>('backupPolicyId');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [BackupPolicy] resource's state with the given [name] and [id].
  static BackupPolicy get(
    String name,
    pulumi.Input<String> id, {
    BackupPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return BackupPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  BackupPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/backupPolicy:BackupPolicy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    backupPolicyId = registerOutput<String>('backupPolicyId');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [BackupPolicy] resource.
  BackupPolicy.reference(String urn)
    : super(
        'appwrite:index/backupPolicy:BackupPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    backupPolicyId = registerOutput<String>('backupPolicyId');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    updatedAt = registerOutput<String>('updatedAt');
  }
}
