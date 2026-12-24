// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_metadata.dart';

/// {@template pulumi_securityinsights_file_import_args_doc}
/// The set of arguments for FileImport.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_file_import_args_doc}
class const FileImportArgs({
  /// The content type of this file.
  required final pulumi.Input<dynamic> contentType,

  /// File import ID
  final pulumi.Input<String?>? fileImportId,

  /// Represents the imported file.
  required final pulumi.Input<FileMetadata> importFile,

  /// Describes how to ingest the records in the file.
  required final pulumi.Input<dynamic> ingestionMode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The source for the data in the file.
  required final pulumi.Input<String> source,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'fileImportId': ?fileImportId,
      'importFile':
          pulumi.Input.mapInputValue<FileMetadata, Map<String, dynamic>>(
            importFile,
            (value) => value.toMap(),
          ),
      'ingestionMode': ingestionMode,
      'resourceGroupName': resourceGroupName,
      'source': source,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], (value) => value),
      fileImportId: pulumi.decodeOptionalInput(
        map['fileImportId'],
        pulumi.decodeString,
      ),
      importFile: pulumi.decodeObjectInput(
        map['importFile'],
        FileMetadata.fromMap,
      ),
      ingestionMode: pulumi.decodeInput(map['ingestionMode'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
