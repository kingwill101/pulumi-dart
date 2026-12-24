// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSqlRoleDefinitionPermission({
  /// A list of data actions that are allowed for the Cosmos DB SQL Role Definition.
  required final pulumi.Input<List<String>> dataActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataActions': dataActions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataActions: pulumi.decodeInput(
        map['dataActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
