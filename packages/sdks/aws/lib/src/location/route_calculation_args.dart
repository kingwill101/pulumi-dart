// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_location_route_calculation_route_calculation_args_doc}
/// The set of arguments for RouteCalculation.
/// {@endtemplate}
/// {@macro pulumi_location_route_calculation_route_calculation_args_doc}
class const RouteCalculationArgs({
  /// The name of the route calculator resource.
  required final pulumi.Input<String> calculatorName,

  /// Specifies the data provider of traffic and road network data.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> dataSource,

  /// The optional description for the route calculator resource.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the route calculator. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'calculatorName': calculatorName,
      'dataSource': dataSource,
      'description': ?description,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      calculatorName: pulumi.decodeInput(
        map['calculatorName'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
