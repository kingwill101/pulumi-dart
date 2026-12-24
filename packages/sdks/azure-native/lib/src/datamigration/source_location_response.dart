// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_response.dart';
import 'sql_file_share_response.dart';

/// Source Location details of backups.
class const SourceLocationResponse({
  /// Source Azure Blob.
  final pulumi.Input<AzureBlobResponse?>? azureBlob,

  /// Source File share.
  final pulumi.Input<SqlFileShareResponse?>? fileShare,

  /// Backup storage Type.
  required final pulumi.Input<String> fileStorageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlob':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobResponse,
            Map<String, dynamic>
          >(azureBlob, (value) => value.toMap()),
      'fileShare':
          ?pulumi.Input.mapOptionalInputValue<
            SqlFileShareResponse,
            Map<String, dynamic>
          >(fileShare, (value) => value.toMap()),
      'fileStorageType': fileStorageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlob: pulumi.decodeOptionalObjectInput(
        map['azureBlob'],
        AzureBlobResponse.fromMap,
      ),
      fileShare: pulumi.decodeOptionalObjectInput(
        map['fileShare'],
        SqlFileShareResponse.fromMap,
      ),
      fileStorageType: pulumi.decodeInput(
        map['fileStorageType'],
        pulumi.decodeString,
      ),
    );
  }
}
