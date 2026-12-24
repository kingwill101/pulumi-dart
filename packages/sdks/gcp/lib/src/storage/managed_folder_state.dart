// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_folder_rapid_cache_config.dart';

/// Input properties used for looking up and filtering ManagedFolder resources.
class const ManagedFolderState({
  /// The name of the bucket that contains the managed folder.
  final pulumi.Input<String?>? bucket,

  /// The timestamp at which this managed folder was created.
  final pulumi.Input<String?>? createTime,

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

  /// The metadata generation of the managed folder.
  final pulumi.Input<String?>? metageneration,

  /// The name of the managed folder expressed as a path. Must include
  /// trailing '/'. For example, `example_dir/example_dir2/`.
  final pulumi.Input<String?>? name,

  /// Configuration options for the rapid cache of a managed folder.
  /// Structure is documented below.
  final pulumi.Input<ManagedFolderRapidCacheConfig?>? rapidCacheConfig,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The timestamp at which this managed folder was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'forceDestroy': ?forceDestroy,
      'metageneration': ?metageneration,
      'name': ?name,
      'rapidCacheConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedFolderRapidCacheConfig,
            Map<String, dynamic>
          >(rapidCacheConfig, (value) => value.toMap()),
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      metageneration: pulumi.decodeOptionalInput(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rapidCacheConfig: pulumi.decodeOptionalObjectInput(
        map['rapidCacheConfig'],
        ManagedFolderRapidCacheConfig.fromMap,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
