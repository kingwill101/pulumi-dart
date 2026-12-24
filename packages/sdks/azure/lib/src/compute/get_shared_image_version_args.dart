// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_shared_image_version_get_shared_image_version_args_doc}
/// Arguments for getSharedImageVersion.
/// {@endtemplate}
/// {@macro pulumi_compute_get_shared_image_version_get_shared_image_version_args_doc}
class const GetSharedImageVersionArgs({
  /// The name of the Shared Image Gallery in which the Shared Image exists.
  required final pulumi.Input<String> galleryName,

  /// The name of the Shared Image in which this Version exists.
  required final pulumi.Input<String> imageName,

  /// The name of the Image Version.
  ///
  /// &gt; **Note:** You may specify `latest` to obtain the latest version or `recent` to obtain the most recently updated version.
  ///
  /// &gt; **Note:** In 3.0, `latest` may return an image version with `excludeFromLatest` set to `true`. Starting from 4.0 onwards `latest` will not return image versions with `exludeFromLatest` set to `true`.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Shared Image Gallery exists.
  required final pulumi.Input<String> resourceGroupName,

  /// Sort available versions taking SemVer versioning scheme into account. Defaults to `false`.
  final pulumi.Input<bool?>? sortVersionsBySemver,

  /// A mapping of tags assigned to the Shared Image.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'galleryName': galleryName,
      'imageName': imageName,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'sortVersionsBySemver': ?sortVersionsBySemver,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      galleryName: pulumi.decodeInput(map['galleryName'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sortVersionsBySemver: pulumi.decodeOptionalInput(
        map['sortVersionsBySemver'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
