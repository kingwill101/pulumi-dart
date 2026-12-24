// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering V2Assertion resources.
class const V2AssertionState({
  /// Unique identifier of the assertion.
  final pulumi.Input<String?>? assertionId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service this assertion belongs to. Changing this value requires creating a new resource.
  final pulumi.Input<String?>? serviceArn,

  /// Text of the resilience assertion.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertionId': ?assertionId,
      'region': ?region,
      'serviceArn': ?serviceArn,
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertionId: pulumi.decodeOptionalInput(
        map['assertionId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceArn: pulumi.decodeOptionalInput(
        map['serviceArn'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
