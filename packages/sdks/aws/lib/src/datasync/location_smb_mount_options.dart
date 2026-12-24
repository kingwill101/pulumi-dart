// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LocationSmbMountOptions({
  /// SMB version that DataSync uses to mount the SMB share. Valid values: `AUTOMATIC`, `SMB1`, `SMB2_0`, `SMB2`, and `SMB3`. Default: `AUTOMATIC`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
