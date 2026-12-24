// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionForwardTargetGroup({
  /// ARN of the target group.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> arn,

  /// Weight. The range is 0 to 999.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'weight': ?weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
