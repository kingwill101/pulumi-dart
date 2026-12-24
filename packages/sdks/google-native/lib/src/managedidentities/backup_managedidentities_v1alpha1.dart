import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_managedidentities_v1alpha1_args.dart';

/// Creates a Backup for a domain.
/// Auto-naming is currently not supported for this resource.
class BackupManagedidentitiesV1alpha1 extends pulumi.CustomResource {
  /// Required. Backup Id, unique name to identify the backups with the following restrictions: * Must be lowercase letters, numbers, and hyphens * Must start with a letter. * Must contain between 1-63 characters. * Must end with a number or a letter. * Must be unique within the domain.
  late final pulumi.Output<String> backupId;

  /// The time the backups was created.
  late final pulumi.Output<String> createTime;

  /// Optional. A short description of the backup.
  late final pulumi.Output<String> description;
  late final pulumi.Output<String> domainId;

  /// Optional. Resource labels to represent user provided metadata.
  late final pulumi.Output<Map<String, String>> labels;

  /// The unique name of the Backup in the form of projects/{project_id}/locations/global/domains/{domain_name}/backups/{name}
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// The current state of the backup.
  late final pulumi.Output<String> state;

  /// Additional information about the current status of this backup, if available.
  late final pulumi.Output<String> statusMessage;

  /// Indicates whether it’s an on-demand backup or scheduled.
  late final pulumi.Output<String> type;

  /// Last update time.
  late final pulumi.Output<String> updateTime;

  /// Creates a new [BackupManagedidentitiesV1alpha1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [BackupManagedidentitiesV1alpha1]. {@macro pulumi_managedidentities_v1alpha1_backup_managedidentities_v1alpha1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  BackupManagedidentitiesV1alpha1(
    String name, {
    BackupManagedidentitiesV1alpha1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:managedidentities/v1alpha1:Backup',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['backupId', 'domainId', 'project'],
         ).merge(options),
       ) {
    backupId = registerOutput<String>('backupId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    domainId = registerOutput<String>('domainId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    statusMessage = registerOutput<String>('statusMessage');
    type = registerOutput<String>('type');
    updateTime = registerOutput<String>('updateTime');
  }

  /// Creates a typed reference to an existing [BackupManagedidentitiesV1alpha1] resource.
  BackupManagedidentitiesV1alpha1.reference(String urn)
    : super(
        'google-native:managedidentities/v1alpha1:Backup',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    backupId = registerOutput<String>('backupId');
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    domainId = registerOutput<String>('domainId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    state = registerOutput<String>('state');
    statusMessage = registerOutput<String>('statusMessage');
    type = registerOutput<String>('type');
    updateTime = registerOutput<String>('updateTime');
  }
}
