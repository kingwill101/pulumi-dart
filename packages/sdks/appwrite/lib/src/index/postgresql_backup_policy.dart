import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_backup_policy_args.dart';
import 'postgresql_backup_policy_state.dart';

class PostgresqlBackupPolicy extends pulumi.CustomResource {
  /// The policy creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The dedicated database ID the policy backs up. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// Whether the policy is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The backup policy name.
  late final pulumi.Output<String> name;

  /// The backup policy ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> postgresqlBackupPolicyId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The single resource the policy backs up, when scoped to one.
  late final pulumi.Output<String> resourceId;

  /// The type of the single resource the policy backs up.
  late final pulumi.Output<String> resourceType;

  /// The resources covered by this policy.
  late final pulumi.Output<List<String>> resources;

  /// How many days to keep each backup before it is deleted automatically.
  late final pulumi.Output<int> retention;

  /// The backup schedule in CRON format, for example `0 3 * * *` for daily at 03:00 UTC.
  late final pulumi.Output<String> schedule;

  /// The services covered by this policy.
  late final pulumi.Output<List<String>> services;

  /// The backup type. `full` takes a complete snapshot; `incremental` stores changes since the last backup. Changing this replaces the policy. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The policy last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [PostgresqlBackupPolicy].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PostgresqlBackupPolicy]. {@macro pulumi_index_postgresql_backup_policy_postgresql_backup_policy_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PostgresqlBackupPolicy(
    String name, {
    PostgresqlBackupPolicyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlBackupPolicy:PostgresqlBackupPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    postgresqlBackupPolicyId = registerOutput<String>(
      'postgresqlBackupPolicyId',
    );
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [PostgresqlBackupPolicy] resource's state with the given [name] and [id].
  static PostgresqlBackupPolicy get(
    String name,
    pulumi.Input<String> id, {
    PostgresqlBackupPolicyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PostgresqlBackupPolicy._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PostgresqlBackupPolicy._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlBackupPolicy:PostgresqlBackupPolicy',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    postgresqlBackupPolicyId = registerOutput<String>(
      'postgresqlBackupPolicyId',
    );
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [PostgresqlBackupPolicy] resource.
  PostgresqlBackupPolicy.reference(String urn)
    : super(
        'appwrite:index/postgresqlBackupPolicy:PostgresqlBackupPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    enabled = registerOutput<bool>('enabled');
    name = registerOutput<String>('name');
    postgresqlBackupPolicyId = registerOutput<String>(
      'postgresqlBackupPolicyId',
    );
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    retention = registerOutput<int>('retention');
    schedule = registerOutput<String>('schedule');
    services = registerOutput<List<String>>(
      'services',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
