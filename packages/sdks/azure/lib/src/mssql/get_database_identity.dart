// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseIdentity({
  /// The list of User Assigned Managed Identity IDs assigned to this Microsoft SQL Database.
  required final pulumi.Input<List<String>> identityIds,

  /// The type of Managed Service Identity that is configured on this Microsoft SQL Database.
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
