// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devicefarm_instance_profile_instance_profile_args_doc}
/// The set of arguments for InstanceProfile.
/// {@endtemplate}
/// {@macro pulumi_devicefarm_instance_profile_instance_profile_args_doc}
class const InstanceProfileArgs({
  /// The description of the instance profile.
  final pulumi.Input<String?>? description,

  /// An array of strings that specifies the list of app packages that should not be cleaned up from the device after a test run.
  final pulumi.Input<List<String>?>? excludeAppPackagesFromCleanups,

  /// The name for the instance profile.
  final pulumi.Input<String?>? name,

  /// When set to `true`, Device Farm removes app packages after a test run. The default value is `false` for private devices.
  final pulumi.Input<bool?>? packageCleanup,

  /// When set to `true`, Device Farm reboots the instance after a test run. The default value is `true`.
  final pulumi.Input<bool?>? rebootAfterUse,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'excludeAppPackagesFromCleanups': ?excludeAppPackagesFromCleanups,
      'name': ?name,
      'packageCleanup': ?packageCleanup,
      'rebootAfterUse': ?rebootAfterUse,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludeAppPackagesFromCleanups: pulumi.decodeOptionalInput(
        map['excludeAppPackagesFromCleanups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageCleanup: pulumi.decodeOptionalInput(
        map['packageCleanup'],
        pulumi.decodeBool,
      ),
      rebootAfterUse: pulumi.decodeOptionalInput(
        map['rebootAfterUse'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
