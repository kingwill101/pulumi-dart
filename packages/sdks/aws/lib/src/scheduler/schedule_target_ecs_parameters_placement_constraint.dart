// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetEcsParametersPlacementConstraint({
  /// A cluster query language expression to apply to the constraint. You cannot specify an expression if the constraint type is `distinctInstance`. For more information, see [Cluster query language](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/cluster-query-language.html) in the Amazon ECS Developer Guide.
  final pulumi.Input<String?>? expression,

  /// The type of constraint. One of: `distinctInstance`, `memberOf`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expression': ?expression, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
