// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering V2ServiceFunction resources.
class const V2ServiceFunctionState({
  /// Criticality level of the service function. Valid values: `PRIMARY`, `SUPPLEMENTAL`.
  final pulumi.Input<String?>? criticality,

  /// Description of the service function.
  final pulumi.Input<String?>? description,

  /// Name of the service function.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service this function belongs to. Changing this value requires creating a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceArn,

  /// Unique identifier of the service function.
  final pulumi.Input<String?>? serviceFunctionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criticality': ?criticality,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'serviceFunctionId': ?serviceFunctionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criticality: pulumi.decodeOptionalInput(
        map['criticality'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      serviceFunctionId: pulumi.decodeOptionalInput(
        map['serviceFunctionId'],
        pulumi.decodeString,
      ),
    );
  }
}
