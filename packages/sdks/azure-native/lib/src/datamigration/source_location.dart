// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob.dart';
import 'sql_file_share.dart';

/// Source Location details of backups.
class const SourceLocation({
  /// Source Azure Blob.
  final pulumi.Input<AzureBlob?>? azureBlob,

  /// Source File share.
  final pulumi.Input<SqlFileShare?>? fileShare,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlob':
          ?pulumi.Input.mapOptionalInputValue<AzureBlob, Map<String, dynamic>>(
            azureBlob,
            (value) => value.toMap(),
          ),
      'fileShare':
          ?pulumi.Input.mapOptionalInputValue<
            SqlFileShare,
            Map<String, dynamic>
          >(fileShare, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlob: pulumi.decodeOptionalObjectInput(
        map['azureBlob'],
        AzureBlob.fromMap,
      ),
      fileShare: pulumi.decodeOptionalObjectInput(
        map['fileShare'],
        SqlFileShare.fromMap,
      ),
    );
  }
}
