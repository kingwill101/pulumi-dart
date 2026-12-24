// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties supplied for Subnet
class const SubnetResponse({
  /// Resource ID of Virtual Network Subnet
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
