// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response.dart';

/// Elastic San Pool Properties
class const ElasticSanResponse({
  /// Encryption specifies the encryption configuration for the Azure Disk pool
  final pulumi.Input<EncryptionResponse?>? encryption,

  /// Managed resource group for the pool.
  required final pulumi.Input<String> resourceGroup,

  /// Sku name
  final pulumi.Input<String?>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'resourceGroup': resourceGroup,
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
    );
  }
}
