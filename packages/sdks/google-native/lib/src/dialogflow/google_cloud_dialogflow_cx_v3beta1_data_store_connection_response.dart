// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A data store connection. It represents a data store in Discovery Engine and the type of the contents it contains.
class const GoogleCloudDialogflowCxV3beta1DataStoreConnectionResponse({
  /// The full name of the referenced data store. Formats: `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}` `projects/{project}/locations/{location}/dataStores/{data_store}`
  required final pulumi.Input<String> dataStore,

  /// The type of the connected data store.
  required final pulumi.Input<String> dataStoreType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': dataStore,
      'dataStoreType': dataStoreType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeInput(map['dataStore'], pulumi.decodeString),
      dataStoreType: pulumi.decodeInput(
        map['dataStoreType'],
        pulumi.decodeString,
      ),
    );
  }
}
