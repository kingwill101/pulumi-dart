// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolRefreshVolume({
  /// Defines how allocation amounts are calculated during the refresh operation for the volume.
  required final pulumi.Input<String> allocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allocation': allocation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocation: pulumi.decodeInput(map['allocation'], pulumi.decodeString),
    );
  }
}
