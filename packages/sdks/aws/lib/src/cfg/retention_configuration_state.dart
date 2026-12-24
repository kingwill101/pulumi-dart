// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RetentionConfiguration resources.
class const RetentionConfigurationState({
  /// The name of the retention configuration object. The object is always named **default**.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The number of days AWS Config stores historical information.
  final pulumi.Input<int?>? retentionPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'retentionPeriodInDays': ?retentionPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriodInDays: pulumi.decodeOptionalInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
