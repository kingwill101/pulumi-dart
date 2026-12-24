// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Data Lake data destination for Analytics Connector.
class const AnalyticsConnectorDataLakeDataDestinationResponse({
  /// The name for the Data Lake.
  required final pulumi.Input<String> dataLakeName,

  /// Name of data destination.
  final pulumi.Input<String?>? name,

  /// Type of data destination.
  /// Expected value is 'datalake'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataLakeName': dataLakeName,
      'name': ?name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataLakeName: pulumi.decodeInput(
        map['dataLakeName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
