// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_plan_rule_copy_action_lifecycle.dart';

class const GetPlanRuleCopyAction({
  /// ARN of the destination backup vault for the copied backup.
  required final pulumi.Input<String> destinationVaultArn,

  /// Lifecycle defining when a recovery point transitions to cold storage and when it expires. See below.
  required final pulumi.Input<List<GetPlanRuleCopyActionLifecycle>> lifecycles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationVaultArn': destinationVaultArn,
      'lifecycles':
          pulumi.Input.mapInputValue<
            List<GetPlanRuleCopyActionLifecycle>,
            List<Map<String, dynamic>>
          >(
            lifecycles,
            (value) =>
                pulumi.Input.encodeList<
                  GetPlanRuleCopyActionLifecycle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationVaultArn: pulumi.decodeInput(
        map['destinationVaultArn'],
        pulumi.decodeString,
      ),
      lifecycles: pulumi.decodeInput(
        map['lifecycles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPlanRuleCopyActionLifecycle.fromMap,
        ),
      ),
    );
  }
}
