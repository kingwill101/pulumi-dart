// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionFileSystemConfig({
  /// ARN of the Amazon EFS Access Point that provides access to the file system.
  required final pulumi.Input<String> arn,

  /// Path where the function can access the file system, starting with `/mnt/`.
  required final pulumi.Input<String> localMountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'localMountPath': localMountPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      localMountPath: pulumi.decodeInput(
        map['localMountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
