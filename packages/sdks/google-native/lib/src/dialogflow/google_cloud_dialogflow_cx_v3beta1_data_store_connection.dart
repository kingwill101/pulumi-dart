// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_data_store_connection_data_store_type.dart';

/// A data store connection. It represents a data store in Discovery Engine and the type of the contents it contains.
class const GoogleCloudDialogflowCxV3beta1DataStoreConnection({
  /// The full name of the referenced data store. Formats: `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}` `projects/{project}/locations/{location}/dataStores/{data_store}`
  final pulumi.Input<String?>? dataStore,

  /// The type of the connected data store.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType?
  >?
  dataStoreType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': ?dataStore,
      'dataStoreType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType,
            String
          >(dataStoreType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeOptionalInput(
        map['dataStore'],
        pulumi.decodeString,
      ),
      dataStoreType: pulumi.decodeEnumOptionalInput(
        map['dataStoreType'],
        GoogleCloudDialogflowCxV3beta1DataStoreConnectionDataStoreType
            .fromValue,
      ),
    );
  }
}
