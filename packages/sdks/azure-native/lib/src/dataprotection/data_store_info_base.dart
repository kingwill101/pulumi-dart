// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataStoreInfo base
class const DataStoreInfoBase({
  /// type of datastore; Operational/Vault/Archive
  required final pulumi.Input<dynamic> dataStoreType,

  /// Type of Datasource object, used to initialize the right inherited type
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreType': dataStoreType,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreType: pulumi.decodeInput(map['dataStoreType'], (value) => value),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
