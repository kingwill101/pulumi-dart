// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailRoutingAddressFilter({
  /// Sorts results in an ascending or descending order.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filter by verified destination addresses.
  required final pulumi.Input<bool> verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': direction, 'verified': verified};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      verified: pulumi.decodeInput(map['verified'], pulumi.decodeBool),
    );
  }
}
