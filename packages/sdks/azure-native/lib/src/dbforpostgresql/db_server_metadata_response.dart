// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_sku_response.dart';

/// Database server metadata.
class const DbServerMetadataResponse({
  /// Location of database server.
  required final pulumi.Input<String> location,

  /// Compute tier and size of the database server. This object is empty for an Azure Database for PostgreSQL single server.
  final pulumi.Input<ServerSkuResponse?>? sku,

  /// Storage size (in MB) for database server.
  final pulumi.Input<int?>? storageMb,

  /// Major version of PostgreSQL database engine.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ServerSkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'storageMb': ?storageMb,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ServerSkuResponse.fromMap,
      ),
      storageMb: pulumi.decodeOptionalInput(map['storageMb'], pulumi.decodeInt),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
