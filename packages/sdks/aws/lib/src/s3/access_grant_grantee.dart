// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccessGrantGrantee({
  /// Grantee identifier.
  required final pulumi.Input<String> granteeIdentifier,

  /// Grantee types. Valid values: `DIRECTORY_USER`, `DIRECTORY_GROUP`, `IAM`.
  required final pulumi.Input<String> granteeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'granteeIdentifier': granteeIdentifier,
      'granteeType': granteeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      granteeIdentifier: pulumi.decodeInput(
        map['granteeIdentifier'],
        pulumi.decodeString,
      ),
      granteeType: pulumi.decodeInput(map['granteeType'], pulumi.decodeString),
    );
  }
}
