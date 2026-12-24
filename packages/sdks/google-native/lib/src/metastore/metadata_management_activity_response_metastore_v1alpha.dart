// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_export_response_metastore_v1alpha.dart';
import 'restore_response_metastore_v1alpha.dart';

/// The metadata management activities of the metastore service.
class const MetadataManagementActivityResponseMetastoreV1alpha({
  /// The latest metadata exports of the metastore service.
  required final pulumi.Input<List<MetadataExportResponseMetastoreV1alpha>>
  metadataExports,

  /// The latest restores of the metastore service.
  required final pulumi.Input<List<RestoreResponseMetastoreV1alpha>> restores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataExports':
          pulumi.Input.mapInputValue<
            List<MetadataExportResponseMetastoreV1alpha>,
            List<Map<String, dynamic>>
          >(
            metadataExports,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataExportResponseMetastoreV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restores':
          pulumi.Input.mapInputValue<
            List<RestoreResponseMetastoreV1alpha>,
            List<Map<String, dynamic>>
          >(
            restores,
            (value) =>
                pulumi.Input.encodeList<
                  RestoreResponseMetastoreV1alpha,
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
          MetadataExportResponseMetastoreV1alpha.fromMap,
        ),
      ),
      restores: pulumi.decodeInput(
        map['restores'],
        (value) => pulumi.decodeObjectList(
          value,
          RestoreResponseMetastoreV1alpha.fromMap,
        ),
      ),
    );
  }
}
