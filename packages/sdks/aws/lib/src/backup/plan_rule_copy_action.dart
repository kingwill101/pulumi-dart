// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_rule_copy_action_lifecycle.dart';

class const PlanRuleCopyAction({
  /// ARN that uniquely identifies the destination backup vault for the copied backup.
  required final pulumi.Input<String> destinationVaultArn,

  /// Lifecycle that defines when a protected resource is copied over to a backup vault and when it expires. Detailed below.
  final pulumi.Input<PlanRuleCopyActionLifecycle?>? lifecycle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationVaultArn': destinationVaultArn,
      'lifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            PlanRuleCopyActionLifecycle,
            Map<String, dynamic>
          >(lifecycle, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationVaultArn: pulumi.decodeInput(
        map['destinationVaultArn'],
        pulumi.decodeString,
      ),
      lifecycle: pulumi.decodeOptionalObjectInput(
        map['lifecycle'],
        PlanRuleCopyActionLifecycle.fromMap,
      ),
    );
  }
}
