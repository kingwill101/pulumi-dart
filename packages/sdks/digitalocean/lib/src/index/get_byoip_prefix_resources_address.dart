// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetByoipPrefixResourcesAddress({
  /// The timestamp when the IP was assigned.
  required final pulumi.Input<String> assignedAt,

  /// The unique identifier of the IP address allocation.
  required final pulumi.Input<int> id,

  /// The IP address.
  required final pulumi.Input<String> ipAddress,

  /// The region where the IP is allocated.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedAt': assignedAt,
      'id': id,
      'ipAddress': ipAddress,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedAt: pulumi.decodeInput(map['assignedAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
