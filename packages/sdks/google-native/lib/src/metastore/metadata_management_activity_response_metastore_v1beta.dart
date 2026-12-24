// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_export_response_metastore_v1beta.dart';
import 'restore_response_metastore_v1beta.dart';

/// The metadata management activities of the metastore service.
class const MetadataManagementActivityResponseMetastoreV1beta({
  /// The latest metadata exports of the metastore service.
  required final pulumi.Input<List<MetadataExportResponseMetastoreV1beta>>
  metadataExports,

  /// The latest restores of the metastore service.
  required final pulumi.Input<List<RestoreResponseMetastoreV1beta>> restores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataExports':
          pulumi.Input.mapInputValue<
            List<MetadataExportResponseMetastoreV1beta>,
            List<Map<String, dynamic>>
          >(
            metadataExports,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataExportResponseMetastoreV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restores':
          pulumi.Input.mapInputValue<
            List<RestoreResponseMetastoreV1beta>,
            List<Map<String, dynamic>>
          >(
            restores,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreResponseMetastoreV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataExports: pulumi.decodeInput(
        map['metadataExports'],
        (value) => pulumi.decodeObjectList(
          value,
          MetadataExportResponseMetastoreV1beta.fromMap,
        ),
      ),
      restores: pulumi.decodeInput(
        map['restores'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreResponseMetastoreV1beta.fromMap,
        ),
      ),
    );
  }
}
