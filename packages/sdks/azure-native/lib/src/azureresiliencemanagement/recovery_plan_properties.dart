// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_groups_setting.dart';

/// Properties of the recovery orchestration plan.
class const RecoveryPlanProperties({
  /// A description of the recovery orchestration plan.
  required final pulumi.Input<String> planDescription,

  /// The type of the recovery orchestration plan, which can be set during creation but cannot be changed afterward.
  required final pulumi.Input<dynamic> planType,

  /// Settings for the recovery orchestration groups associated with the recovery orchestration plan.
  required final pulumi.Input<RecoveryGroupsSetting> recoveryGroupsSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'planDescription': planDescription,
      'planType': planType,
      'recoveryGroupsSetting':
          pulumi.Input.mapInputValue<
            RecoveryGroupsSetting,
            Map<String, dynamic>
          >(recoveryGroupsSetting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      planDescription: pulumi.decodeInput(
        map['planDescription'],
        pulumi.decodeString,
      ),
      planType: pulumi.decodeInput(map['planType'], (value) => value),
      recoveryGroupsSetting: pulumi.decodeObjectInput(
        map['recoveryGroupsSetting'],
        RecoveryGroupsSetting.fromMap,
      ),
    );
  }
}
