// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceAccessRoleResponse({
  /// The actions.
  final pulumi.Input<List<String>?>? actions,

  /// The allowed group claims.
  final pulumi.Input<List<String>?>? allowedGroupClaims,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'allowedGroupClaims': ?allowedGroupClaims,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedGroupClaims: pulumi.decodeOptionalInput(
        map['allowedGroupClaims'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
