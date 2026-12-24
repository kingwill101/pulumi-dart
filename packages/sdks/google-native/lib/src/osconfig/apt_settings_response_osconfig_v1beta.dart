// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Apt patching is completed by executing `apt-get update && apt-get upgrade`. Additional options can be set to control how this is executed.
class const AptSettingsResponseOsconfigV1beta({
  /// List of packages to exclude from update. These packages will be excluded
  required final pulumi.Input<List<String>> excludes,

  /// An exclusive list of packages to be updated. These are the only packages that will be updated. If these packages are not installed, they will be ignored. This field cannot be specified with any other patch configuration fields.
  required final pulumi.Input<List<String>> exclusivePackages,

  /// By changing the type to DIST, the patching is performed using `apt-get dist-upgrade` instead.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes': excludes,
      'exclusivePackages': exclusivePackages,
      'type': type,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
