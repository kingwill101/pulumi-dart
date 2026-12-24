// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudAppPersistentDisk({
  /// Specifies the mount path of the persistent disk. Defaults to `/persistent`.
  final pulumi.Input<String?>? mountPath,

  /// Specifies the size of the persistent disk in GB. Possible values are between `0` and `50`.
  required final pulumi.Input<int> sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPath': ?mountPath, 'sizeInGb': sizeInGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      sizeInGb: pulumi.decodeInput(map['sizeInGb'], pulumi.decodeInt),
    );
  }
}
