// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_pim_role_eligibility_schedule_args_doc}
/// Arguments for getPimRoleEligibilitySchedule.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_pim_role_eligibility_schedule_args_doc}
class const GetPimRoleEligibilityScheduleArgs({
  /// The name (guid) of the role eligibility schedule request to get.
  required final pulumi.Input<String> roleEligibilityScheduleRequestName,

  /// The scope of the role eligibility schedule request.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'roleEligibilityScheduleRequestName': roleEligibilityScheduleRequestName,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleEligibilityScheduleRequestName: pulumi.decodeInput(
        map['roleEligibilityScheduleRequestName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
