// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRouteCalculator.
class const GetRouteCalculatorResult({
  /// ARN for the Route calculator resource. Use the ARN when you specify a resource across AWS.
  final String? calculatorArn,
  final String? calculatorName,

  /// Timestamp for when the route calculator resource was created in ISO 8601 format.
  final String? createTime,

  /// Data provider of traffic and road network data.
  final String? dataSource,

  /// Optional description of the route calculator resource.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Key-value map of resource tags for the route calculator.
  final Map<String, String>? tags,

  /// Timestamp for when the route calculator resource was last updated in ISO 8601 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calculatorArn': ?calculatorArn,
      'calculatorName': ?calculatorName,
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'description': ?description,
      'id': ?id,
      'region': ?region,
      'tags': ?tags,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calculatorArn: pulumi.decodeOptional(
        map['calculatorArn'],
        pulumi.decodeString,
      ),
      calculatorName: pulumi.decodeOptional(
        map['calculatorName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSource: pulumi.decodeOptional(map['dataSource'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
