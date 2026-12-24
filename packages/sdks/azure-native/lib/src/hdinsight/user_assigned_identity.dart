// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The User Assigned Identity
class const UserAssignedIdentity({
  /// The tenant id of user assigned identity.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tenantId': ?tenantId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
