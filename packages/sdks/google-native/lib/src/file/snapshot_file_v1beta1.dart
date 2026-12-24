import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_file_v1beta1_args.dart';

/// Creates a snapshot.
/// Auto-naming is currently not supported for this resource.
class SnapshotFileV1beta1 extends pulumi.CustomResource {
  /// The time when the snapshot was created.
  late final pulumi.Output<String> createTime;

  /// A description of the snapshot with 2048 characters or less. Requests with longer descriptions will be rejected.
  late final pulumi.Output<String> description;

  /// The amount of bytes needed to allocate a full copy of the snapshot content
  late final pulumi.Output<String> filesystemUsedBytes;
  late final pulumi.Output<String> instanceId;

  /// Resource labels to represent user provided metadata.
  late final pulumi.Output<Map<String, String>> labels;
  late final pulumi.Output<String> location;

  /// The resource name of the snapshot, in the format `projects/{project_id}/locations/{location_id}/instances/{instance_id}/snapshots/{snapshot_id}`.
  late final pulumi.Output<String> name;
  late final pulumi.Output<String> project;

  /// Required. The ID to use for the snapshot. The ID must be unique within the specified instance. This value must start with a lowercase letter followed by up to 62 lowercase letters, numbers, or hyphens, and cannot end with a hyphen.
  late final pulumi.Output<String> snapshotId;

  /// The snapshot state.
  late final pulumi.Output<String> state;

  /// Creates a new [SnapshotFileV1beta1].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SnapshotFileV1beta1]. {@macro pulumi_file_v1beta1_snapshot_file_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SnapshotFileV1beta1(
    String name, {
    SnapshotFileV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:file/v1beta1:Snapshot',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'instanceId',
             'location',
             'project',
             'snapshotId',
           ],
         ).merge(options),
       ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filesystemUsedBytes = registerOutput<String>('filesystemUsedBytes');
    instanceId = registerOutput<String>('instanceId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    snapshotId = registerOutput<String>('snapshotId');
    state = registerOutput<String>('state');
  }

  /// Creates a typed reference to an existing [SnapshotFileV1beta1] resource.
  SnapshotFileV1beta1.reference(String urn)
    : super(
        'google-native:file/v1beta1:Snapshot',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    createTime = registerOutput<String>('createTime');
    description = registerOutput<String>('description');
    filesystemUsedBytes = registerOutput<String>('filesystemUsedBytes');
    instanceId = registerOutput<String>('instanceId');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    project = registerOutput<String>('project');
    snapshotId = registerOutput<String>('snapshotId');
    state = registerOutput<String>('state');
  }
}
