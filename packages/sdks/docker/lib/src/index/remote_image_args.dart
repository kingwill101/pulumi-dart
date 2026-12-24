// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_image_build.dart';

/// {@template pulumi_index_remote_image_remote_image_args_doc}
/// The set of arguments for RemoteImage.
/// {@endtemplate}
/// {@macro pulumi_index_remote_image_remote_image_args_doc}
class const RemoteImageArgs({
  /// Configuration to build an image. Requires the `Use containerd for pulling and storing images` option to be disabled in the Docker Host(https://github.com/kreuzwerker/terraform-provider-docker/issues/534). Please see [docker build command reference](https://docs.docker.com/engine/reference/commandline/build/#options) too.
  final pulumi.Input<RemoteImageBuild?>? build,

  /// If true, then the image is removed forcibly when the resource is destroyed.
  final pulumi.Input<bool?>? forceRemove,

  /// If true, then the Docker image won't be deleted on destroy operation. If this is false, it will delete the image from the docker local storage on destroy operation.
  final pulumi.Input<bool?>? keepLocally,

  /// The name of the Docker image, including any tags or SHA256 repo digests.
  required final pulumi.Input<String> name,

  /// The platform to use when pulling the image. Defaults to the platform of the current machine.
  final pulumi.Input<String?>? platform,

  /// List of values which cause an image pull when changed. This is used to store the image digest from the registry when using the docker*registry*image.
  final pulumi.Input<List<String>?>? pullTriggers,

  /// A map of arbitrary strings that, when changed, will force the `docker.RemoteImage` resource to be replaced. This can be used to rebuild an image when contents of source code folders change
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'build':
          ?pulumi.Input.mapOptionalInputValue<
            RemoteImageBuild,
            Map<String, dynamic>
          >(build, (value) => value.toMap()),
      'forceRemove': ?forceRemove,
      'keepLocally': ?keepLocally,
      'name': name,
      'platform': ?platform,
      'pullTriggers': ?pullTriggers,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      build: pulumi.decodeOptionalObjectInput(
        map['build'],
        RemoteImageBuild.fromMap,
      ),
      forceRemove: pulumi.decodeOptionalInput(
        map['forceRemove'],
        pulumi.decodeBool,
      ),
      keepLocally: pulumi.decodeOptionalInput(
        map['keepLocally'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      pullTriggers: pulumi.decodeOptionalInput(
        map['pullTriggers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
