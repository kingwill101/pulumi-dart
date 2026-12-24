// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure NetApp Files properties.
class const AzureNetAppFilesStoreResponse({
  /// The kind of the backing storage store.
  /// Expected value is 'AzureNetAppFiles'.
  required final pulumi.Input<String> kind,

  /// The associated Azure NetApp Files volume ID.
  required final pulumi.Input<String> netAppVolumeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': kind, 'netAppVolumeId': netAppVolumeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      netAppVolumeId: pulumi.decodeInput(
        map['netAppVolumeId'],
        pulumi.decodeString,
      ),
    );
  }
}
