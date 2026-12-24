// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration parameters used while performing automatic AZ balancing.
class const AutomaticZoneRebalancingPolicyResponse({
  /// Specifies whether Automatic AZ Balancing should be enabled on the virtual machine scale set. The default value is false.
  final pulumi.Input<bool?>? enabled,

  /// Type of rebalance behavior that will be used for recreating virtual machines in the scale set across availability zones. Default and only supported value for now is CreateBeforeDelete.
  final pulumi.Input<String?>? rebalanceBehavior,

  /// Type of rebalance strategy that will be used for rebalancing virtual machines in the scale set across availability zones. Default and only supported value for now is Recreate.
  final pulumi.Input<String?>? rebalanceStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'rebalanceBehavior': ?rebalanceBehavior,
      'rebalanceStrategy': ?rebalanceStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      rebalanceBehavior: pulumi.decodeOptionalInput(
        map['rebalanceBehavior'],
        pulumi.decodeString,
      ),
      rebalanceStrategy: pulumi.decodeOptionalInput(
        map['rebalanceStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
