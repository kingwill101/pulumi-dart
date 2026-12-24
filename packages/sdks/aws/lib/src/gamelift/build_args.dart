// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'build_storage_location.dart';

/// {@template pulumi_gamelift_build_build_args_doc}
/// The set of arguments for Build.
/// {@endtemplate}
/// {@macro pulumi_gamelift_build_build_args_doc}
class const BuildArgs({
  /// Name of the build
  final pulumi.Input<String?>? name,

  /// Operating system that the game server binaries are built to run on. Valid values: `WINDOWS_2012`, `AMAZON_LINUX`, `AMAZON_LINUX_2`, `WINDOWS_2016`, `AMAZON_LINUX_2023`.
  required final pulumi.Input<String> operatingSystem,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Information indicating where your game build files are stored. See below.
  required final pulumi.Input<BuildStorageLocation> storageLocation,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Version that is associated with this build.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'operatingSystem': operatingSystem,
      'region': ?region,
      'storageLocation':
          pulumi.Input.mapInputValue<
            BuildStorageLocation,
            Map<String, dynamic>
          >(storageLocation, (value) => value.toMap()),
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operatingSystem: pulumi.decodeInput(
        map['operatingSystem'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageLocation: pulumi.decodeObjectInput(
        map['storageLocation'],
        BuildStorageLocation.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
