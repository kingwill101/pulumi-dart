// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelIcebergDestinationCatalog({
  /// ARN of the federated AWS Glue Data Catalog that projects the S3 Tables bucket.
  final pulumi.Input<String?>? catalogArn,

  /// ARN of the S3 Tables bucket that backs the Apache Iceberg warehouse.
  final pulumi.Input<String?>? warehouseLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogArn': ?catalogArn,
      'warehouseLocation': ?warehouseLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogArn: pulumi.decodeOptionalInput(
        map['catalogArn'],
        pulumi.decodeString,
      ),
      warehouseLocation: pulumi.decodeOptionalInput(
        map['warehouseLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
