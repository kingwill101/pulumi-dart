// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeCreateSource({
  /// Specifies the ID of the source to create the Elastic SAN Volume from. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceId,

  /// Specifies the type of the source to create the Elastic SAN Volume from. Possible values are `Disk`, `DiskRestorePoint`, `DiskSnapshot` and `VolumeSnapshot`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceId': sourceId, 'sourceType': sourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
