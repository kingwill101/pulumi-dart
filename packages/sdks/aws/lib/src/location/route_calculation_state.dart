// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteCalculation resources.
class const RouteCalculationState({
  /// ARN for the Route calculator resource. Use the ARN when you specify a resource across AWS.
  final pulumi.Input<String?>? calculatorArn,

  /// The name of the route calculator resource.
  final pulumi.Input<String?>? calculatorName,

  /// The timestamp for when the route calculator resource was created in ISO 8601 format.
  final pulumi.Input<String?>? createTime,

  /// Specifies the data provider of traffic and road network data.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? dataSource,

  /// The optional description for the route calculator resource.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the route calculator. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The timestamp for when the route calculator resource was last update in ISO 8601.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calculatorArn': ?calculatorArn,
      'calculatorName': ?calculatorName,
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'description': ?description,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calculatorArn: pulumi.decodeOptionalInput(
        map['calculatorArn'],
        pulumi.decodeString,
      ),
      calculatorName: pulumi.decodeOptionalInput(
        map['calculatorName'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
