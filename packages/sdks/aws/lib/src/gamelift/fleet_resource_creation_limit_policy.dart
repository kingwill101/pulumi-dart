// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetResourceCreationLimitPolicy({
  /// Maximum number of game sessions that an individual can create during the policy period.
  final pulumi.Input<int?>? newGameSessionsPerCreator,

  /// Time span used in evaluating the resource creation limit policy.
  final pulumi.Input<int?>? policyPeriodInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'newGameSessionsPerCreator': ?newGameSessionsPerCreator,
      'policyPeriodInMinutes': ?policyPeriodInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      newGameSessionsPerCreator: pulumi.decodeOptionalInput(
        map['newGameSessionsPerCreator'],
        pulumi.decodeInt,
      ),
      policyPeriodInMinutes: pulumi.decodeOptionalInput(
        map['policyPeriodInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
