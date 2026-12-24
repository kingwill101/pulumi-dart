// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_data_catalog_credential.dart';

/// {@template pulumi_index_r2_data_catalog_r2_data_catalog_args_doc}
/// The set of arguments for R2DataCatalog.
/// {@endtemplate}
/// {@macro pulumi_index_r2_data_catalog_r2_data_catalog_args_doc}
class const R2DataCatalogArgs({
  /// Use this to identify the account.
  required final pulumi.Input<String> accountId,

  /// Specifies the R2 bucket name.
  required final pulumi.Input<String> bucketName,

  /// Contains request to store catalog credentials.
  final pulumi.Input<R2DataCatalogCredential?>? credential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'bucketName': bucketName,
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            R2DataCatalogCredential,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        R2DataCatalogCredential.fromMap,
      ),
    );
  }
}
