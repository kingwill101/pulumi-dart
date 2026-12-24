// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpectrumApplicationFilter({
  /// Sets the direction by which results are ordered.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Application field by which results are ordered.
  /// Available values: "protocol", "app*id", "created*on", "modifiedOn", "dns".
  required final pulumi.Input<String> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': direction, 'order': order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
    );
  }
}
