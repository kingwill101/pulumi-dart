import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'storage_version_migration_patch_storagemigration_k8s_io_v1beta1_args.dart';
import 'storage_version_migration_spec_patch_storagemigration_k8s_io_v1beta1.dart';
import 'storage_version_migration_status_patch_storagemigration_k8s_io_v1beta1.dart';

/// Patch resources are used to modify existing Kubernetes resources by using
/// Server-Side Apply updates. The name of the resource must be specified, but all other properties are optional. More than
/// one patch may be applied to the same resource, and a random FieldManager name will be used for each Patch resource.
/// Conflicts will result in an error by default, but can be forced using the "pulumi.com/patchForce" annotation. See the
/// [Server-Side Apply Docs](https://www.pulumi.com/registry/packages/kubernetes/how-to-guides/managing-resources-with-server-side-apply/) for
/// additional information about using Server-Side Apply to manage Kubernetes resources with Pulumi.
/// StorageVersionMigration represents a migration of stored data to the latest storage version.
class StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource
    extends pulumi.CustomResource {
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  late final pulumi.Output<String?> apiVersion;

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  late final pulumi.Output<String?> kind;

  /// Standard object metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  late final pulumi.Output<ObjectMetaPatch?> metadata;

  /// Specification of the migration.
  late final pulumi.Output<
    StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1?
  >
  spec;

  /// Status of the migration.
  late final pulumi.Output<
    StorageVersionMigrationStatusPatchStoragemigrationK8sIoV1beta1?
  >
  status;

  /// Creates a new [StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource]. {@macro pulumi_storagemigration_k8s_io_v1beta1_storage_version_migration_patch_storagemigration_k8s_io_v1beta1_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource(
    String name, {
    StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Args? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'kubernetes:storagemigration.k8s.io/v1beta1:StorageVersionMigrationPatch',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    apiVersion = registerOutput<String?>('apiVersion');
    kind = registerOutput<String?>('kind');
    metadata = registerOutput<ObjectMetaPatch?>(
      'metadata',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ObjectMetaPatch.fromMap),
    );
    spec =
        registerOutput<
          StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1?
        >(
          'spec',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1
                .fromMap,
          ),
        );
    status =
        registerOutput<
          StorageVersionMigrationStatusPatchStoragemigrationK8sIoV1beta1?
        >(
          'status',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageVersionMigrationStatusPatchStoragemigrationK8sIoV1beta1
                .fromMap,
          ),
        );
  }

  /// Creates a typed reference to an existing [StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource] resource.
  StorageVersionMigrationPatchStoragemigrationK8sIoV1beta1Resource.reference(
    String urn,
  ) : super(
        'kubernetes:storagemigration.k8s.io/v1beta1:StorageVersionMigrationPatch',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    apiVersion = registerOutput<String?>('apiVersion');
    kind = registerOutput<String?>('kind');
    metadata = registerOutput<ObjectMetaPatch?>(
      'metadata',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, ObjectMetaPatch.fromMap),
    );
    spec =
        registerOutput<
          StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1?
        >(
          'spec',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageVersionMigrationSpecPatchStoragemigrationK8sIoV1beta1
                .fromMap,
          ),
        );
    status =
        registerOutput<
          StorageVersionMigrationStatusPatchStoragemigrationK8sIoV1beta1?
        >(
          'status',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            StorageVersionMigrationStatusPatchStoragemigrationK8sIoV1beta1
                .fromMap,
          ),
        );
  }
}
