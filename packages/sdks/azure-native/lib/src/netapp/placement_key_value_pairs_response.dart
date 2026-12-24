// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application specific parameters for the placement of volumes in the volume group
class const PlacementKeyValuePairsResponse({
  /// Key for an application specific parameter for the placement of volumes in the volume group
  required final pulumi.Input<String> key,

  /// Value for an application specific parameter for the placement of volumes in the volume group
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
