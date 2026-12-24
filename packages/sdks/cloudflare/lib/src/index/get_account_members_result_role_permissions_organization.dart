// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountMembersResultRolePermissionsOrganization({
  required final pulumi.Input<bool> read,
  required final pulumi.Input<bool> write,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'read': read, 'write': write};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      read: pulumi.decodeInput(map['read'], pulumi.decodeBool),
      write: pulumi.decodeInput(map['write'], pulumi.decodeBool),
    );
  }
}
