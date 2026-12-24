// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_dataset_blob_storage_get_dataset_blob_storage_args_doc}
/// Arguments for getDatasetBlobStorage.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_dataset_blob_storage_get_dataset_blob_storage_args_doc}
class const GetDatasetBlobStorageArgs({
  /// The ID of the Data Share in which this Data Share Blob Storage Dataset should be created.
  required final pulumi.Input<String> dataShareId,

  /// The name of this Data Share Blob Storage Dataset.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataShareId': dataShareId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataShareId: pulumi.decodeInput(map['dataShareId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
