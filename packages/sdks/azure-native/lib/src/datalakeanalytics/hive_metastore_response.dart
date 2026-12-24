// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HiveMetastoreResponse({
  /// The databaseName for the Hive MetaStore
  required final pulumi.Input<String> databaseName,

  /// The resource identifier.
  required final pulumi.Input<String> id,

  /// The resource name.
  required final pulumi.Input<String> name,

  /// The current state of the NestedResource
  required final pulumi.Input<String> nestedResourceProvisioningState,

  /// The password for the Hive MetaStore
  required final pulumi.Input<String> password,

  /// The runtimeVersion for the Hive MetaStore
  required final pulumi.Input<String> runtimeVersion,

  /// The serverUri for the Hive MetaStore
  required final pulumi.Input<String> serverUri,

  /// The resource type.
  required final pulumi.Input<String> type,

  /// The userName for the Hive MetaStore
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'id': id,
      'name': name,
      'nestedResourceProvisioningState': nestedResourceProvisioningState,
      'password': password,
      'runtimeVersion': runtimeVersion,
      'serverUri': serverUri,
      'type': type,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nestedResourceProvisioningState: pulumi.decodeInput(
        map['nestedResourceProvisioningState'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      serverUri: pulumi.decodeInput(map['serverUri'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
