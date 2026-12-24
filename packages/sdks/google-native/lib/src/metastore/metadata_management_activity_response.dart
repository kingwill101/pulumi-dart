// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_export_response.dart';
import 'restore_response.dart';

/// The metadata management activities of the metastore service.
class const MetadataManagementActivityResponse({
  /// The latest metadata exports of the metastore service.
  required final pulumi.Input<List<MetadataExportResponse>> metadataExports,

  /// The latest restores of the metastore service.
  required final pulumi.Input<List<RestoreResponse>> restores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataExports':
          pulumi.Input.mapInputValue<
            List<MetadataExportResponse>,
            List<Map<String, dynamic>>
          >(
            metadataExports,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataExportResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'restores':
          pulumi.Input.mapInputValue<
            List<RestoreResponse>,
            List<Map<String, dynamic>>
          >(
            restores,
            (value) =>
                pulumi.Input.encodeList<RestoreResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataExports: pulumi.decodeInput(
        map['metadataExports'],
        (value) =>
            pulumi.decodeObjectList(value, MetadataExportResponse.fromMap),
      ),
      restores: pulumi.decodeInput(
        map['restores'],
        (value) => pulumi.decodeObjectList(value, RestoreResponse.fromMap),
      ),
    );
  }
}
