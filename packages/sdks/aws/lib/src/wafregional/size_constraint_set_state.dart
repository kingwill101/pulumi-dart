// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'size_constraint_set_size_constraint.dart';

/// Input properties used for looking up and filtering SizeConstraintSet resources.
class const SizeConstraintSetState({
  /// ARN of the WAF Size Constraint Set.
  final pulumi.Input<String?>? arn,

  /// Name or description of the Size Constraint Set.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parts of web requests that you want to inspect the size of. See `sizeConstraints` Block below for details.
  final pulumi.Input<List<SizeConstraintSetSizeConstraint>?>? sizeConstraints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'region': ?region,
      'sizeConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<SizeConstraintSetSizeConstraint>,
            List<Map<String, dynamic>>
          >(
            sizeConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  SizeConstraintSetSizeConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sizeConstraints: pulumi.decodeOptionalInput(
        map['sizeConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          SizeConstraintSetSizeConstraint.fromMap,
        ),
      ),
    );
  }
}
