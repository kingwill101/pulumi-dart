// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MongoClusterIdentity({
  /// A list of one or more Resource IDs for User Assigned Managed identities to assign.
  ///
  /// &gt; **Note:** Required when `type` is set to `UserAssigned`.
  required final pulumi.Input<List<String>> identityIds,

  /// The type of managed identity to assign. Possible value is `UserAssigned`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identityIds': identityIds, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityIds: pulumi.decodeInput(
        map['identityIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
