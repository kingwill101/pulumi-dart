// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the discovered dataset data point properties.
class const NamespaceDiscoveredDatasetDataPointResponse({
  /// Stringified JSON that contains connector-specific configuration for the data point. For OPC UA, this could include configuration like, publishingInterval, samplingInterval, and queueSize.
  final pulumi.Input<String?>? dataPointConfiguration,

  /// The address of the source of the data in the asset (e.g. URL) so that a client can access the data source on the asset.
  required final pulumi.Input<String> dataSource,

  /// UTC timestamp indicating when the data point was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// The name of the data point.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPointConfiguration': ?dataPointConfiguration,
      'dataSource': dataSource,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPointConfiguration: pulumi.decodeOptionalInput(
        map['dataPointConfiguration'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}
