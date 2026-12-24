// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchDeploymentPatchConfigYum({
  /// List of packages to exclude from update. These packages will be excluded.
  final pulumi.Input<List<String>?>? excludes,

  /// An exclusive list of packages to be updated. These are the only packages that will be updated.
  /// If these packages are not installed, they will be ignored. This field cannot be specified with
  /// any other patch configuration fields.
  final pulumi.Input<List<String>?>? exclusivePackages,

  /// Will cause patch to run yum update-minimal instead.
  final pulumi.Input<bool?>? minimal,

  /// Adds the --security flag to yum update. Not supported on all platforms.
  final pulumi.Input<bool?>? security,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes': ?excludes,
      'exclusivePackages': ?exclusivePackages,
      'minimal': ?minimal,
      'security': ?security,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusivePackages: pulumi.decodeOptionalInput(
        map['exclusivePackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minimal: pulumi.decodeOptionalInput(map['minimal'], pulumi.decodeBool),
      security: pulumi.decodeOptionalInput(map['security'], pulumi.decodeBool),
    );
  }
}
