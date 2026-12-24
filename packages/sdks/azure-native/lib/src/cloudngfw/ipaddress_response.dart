// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Address
class const IPAddressResponse({
  /// Address value
  final pulumi.Input<String?>? address,

  /// Resource Id
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address, 'resourceId': ?resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
