// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_repository_association_s3_auto_export_policy.dart';
import 'data_repository_association_s3_auto_import_policy.dart';

class const DataRepositoryAssociationS3({
  /// Type of updated objects that are automatically exported from your file system to the linked S3 bucket. See the `autoExportPolicy` Block below.
  final pulumi.Input<DataRepositoryAssociationS3AutoExportPolicy?>?
  autoExportPolicy,

  /// Type of updated objects that are automatically imported from the linked S3 bucket to your file system. See the `autoImportPolicy` Block below.
  final pulumi.Input<DataRepositoryAssociationS3AutoImportPolicy?>?
  autoImportPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoExportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DataRepositoryAssociationS3AutoExportPolicy,
            Map<String, dynamic>
          >(autoExportPolicy, (value) => value.toMap()),
      'autoImportPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DataRepositoryAssociationS3AutoImportPolicy,
            Map<String, dynamic>
          >(autoImportPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoExportPolicy: pulumi.decodeOptionalObjectInput(
        map['autoExportPolicy'],
        DataRepositoryAssociationS3AutoExportPolicy.fromMap,
      ),
      autoImportPolicy: pulumi.decodeOptionalObjectInput(
        map['autoImportPolicy'],
        DataRepositoryAssociationS3AutoImportPolicy.fromMap,
      ),
    );
  }
}
