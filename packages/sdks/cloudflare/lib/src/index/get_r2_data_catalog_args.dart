// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_r2_data_catalog_get_r2_data_catalog_args_doc}
/// Arguments for getR2DataCatalog.
/// {@endtemplate}
/// {@macro pulumi_index_get_r2_data_catalog_get_r2_data_catalog_args_doc}
class const GetR2DataCatalogArgs({
  /// Use this to identify the account.
  final pulumi.Input<String?>? accountId,

  /// Specifies the R2 bucket name.
  required final pulumi.Input<String> bucketName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'bucketName': bucketName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
    );
  }
}
