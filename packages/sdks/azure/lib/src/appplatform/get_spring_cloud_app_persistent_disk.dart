// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpringCloudAppPersistentDisk({
  /// The mount path of the persistent disk.
  required final pulumi.Input<String> mountPath,

  /// The size of the persistent disk in GB.
  required final pulumi.Input<int> sizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPath': mountPath, 'sizeInGb': sizeInGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      sizeInGb: pulumi.decodeInput(map['sizeInGb'], pulumi.decodeInt),
    );
  }
}
