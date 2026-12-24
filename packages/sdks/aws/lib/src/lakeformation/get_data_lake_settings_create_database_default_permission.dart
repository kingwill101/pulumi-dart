// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataLakeSettingsCreateDatabaseDefaultPermission({
  /// List of permissions granted to the principal.
  required final pulumi.Input<List<String>> permissions,

  /// Principal who is granted permissions.
  required final pulumi.Input<String> principal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissions': permissions,
      'principal': principal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principal: pulumi.decodeInput(map['principal'], pulumi.decodeString),
    );
  }
}
