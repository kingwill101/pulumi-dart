// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Yum patching is performed by executing `yum update`. Additional options can be set to control how this is executed. Note that not all settings are supported on all platforms.
class const YumSettingsResponseOsconfigV1beta({
  /// List of packages to exclude from update. These packages are excluded by using the yum `--exclude` flag.
  required final pulumi.Input<List<String>> excludes,

  /// An exclusive list of packages to be updated. These are the only packages that will be updated. If these packages are not installed, they will be ignored. This field must not be specified with any other patch configuration fields.
  required final pulumi.Input<List<String>> exclusivePackages,

  /// Will cause patch to run `yum update-minimal` instead.
  required final pulumi.Input<bool> minimal,

  /// Adds the `--security` flag to `yum update`. Not supported on all platforms.
  required final pulumi.Input<bool> security,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes': excludes,
      'exclusivePackages': exclusivePackages,
      'minimal': minimal,
      'security': security,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exclusivePackages: pulumi.decodeInput(
        map['exclusivePackages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minimal: pulumi.decodeInput(map['minimal'], pulumi.decodeBool),
      security: pulumi.decodeInput(map['security'], pulumi.decodeBool),
    );
  }
}
