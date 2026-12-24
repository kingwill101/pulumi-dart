// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyTimeZone({
  /// IANA Time Zone Database time zone. For example "America/New_York".
  required final pulumi.Input<String> id,

  /// IANA Time Zone Database version number. For example "2019a".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
