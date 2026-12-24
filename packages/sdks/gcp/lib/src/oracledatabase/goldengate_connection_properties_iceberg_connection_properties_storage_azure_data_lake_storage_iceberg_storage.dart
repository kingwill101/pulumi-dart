// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesStorageAzureDataLakeStorageIcebergStorage({
  /// The account key of Azure Data Lake Storage.
  final pulumi.Input<String?>? accountKeySecret,

  /// The account of Azure Data Lake Storage.
  required final pulumi.Input<String> azureAccount,

  /// The container of Azure Data Lake Storage.
  required final pulumi.Input<String> container,

  /// The endpoint of Azure Data Lake Storage.
  final pulumi.Input<String?>? endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKeySecret': ?accountKeySecret,
      'azureAccount': azureAccount,
      'container': container,
      'endpoint': ?endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKeySecret: pulumi.decodeOptionalInput(
        map['accountKeySecret'],
        pulumi.decodeString,
      ),
      azureAccount: pulumi.decodeInput(
        map['azureAccount'],
        pulumi.decodeString,
      ),
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
