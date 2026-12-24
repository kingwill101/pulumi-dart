// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User principals.
class const PrincipalsResponse({
  /// Object Id for the user
  final pulumi.Input<String?>? objectId,

  /// UPN of the user.
  final pulumi.Input<String?>? upn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectId': ?objectId, 'upn': ?upn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      upn: pulumi.decodeOptionalInput(map['upn'], pulumi.decodeString),
    );
  }
}
