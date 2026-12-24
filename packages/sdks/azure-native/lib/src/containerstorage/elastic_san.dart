// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';

/// Elastic San Pool Properties
class const ElasticSan({
  /// Encryption specifies the encryption configuration for the Azure Disk pool
  final pulumi.Input<Encryption?>? encryption,

  /// Sku name
  final pulumi.Input<dynamic>? skuName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'skuName': ?skuName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], (value) => value),
    );
  }
}
