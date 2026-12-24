// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_folder_rapid_cache_config.dart';

/// {@template pulumi_storage_managed_folder_managed_folder_args_doc}
/// The set of arguments for ManagedFolder.
/// {@endtemplate}
/// {@macro pulumi_storage_managed_folder_managed_folder_args_doc}
class const ManagedFolderArgs({
  /// The name of the bucket that contains the managed folder.
  required final pulumi.Input<String> bucket,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Allows the deletion of a managed folder even if contains
  /// objects. If a non-empty managed folder is deleted, any objects
  /// within the folder will remain in a simulated folder with the
  /// same name.
  final pulumi.Input<bool?>? forceDestroy,

  /// The name of the managed folder expressed as a path. Must include
  /// trailing '/'. For example, `example_dir/example_dir2/`.
  final pulumi.Input<String?>? name,

  /// Configuration options for the rapid cache of a managed folder.
  /// Structure is documented below.
  final pulumi.Input<ManagedFolderRapidCacheConfig?>? rapidCacheConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'deletionPolicy': ?deletionPolicy,
      'forceDestroy': ?forceDestroy,
      'name': ?name,
      'rapidCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedFolderRapidCacheConfig,
            Map<String, dynamic>
          >(rapidCacheConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rapidCacheConfig: pulumi.decodeOptionalObjectInput(
        map['rapidCacheConfig'],
        ManagedFolderRapidCacheConfig.fromMap,
      ),
    );
  }
}
