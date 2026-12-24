// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcm un-protected disk details.
class const InMageRcmUnProtectedDiskDetailsResponse({
  /// The disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The disk name.
  required final pulumi.Input<String> diskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'diskId': diskId,
      'diskName': diskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
    );
  }
}
