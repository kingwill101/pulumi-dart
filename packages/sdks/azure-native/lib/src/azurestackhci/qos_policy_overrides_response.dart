// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The QoSPolicyOverrides of a cluster.
class const QosPolicyOverridesResponse({
  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<String?>? bandwidthPercentageSMB,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<String?>? priorityValue8021ActionCluster,

  /// This parameter should only be modified based on your OEM guidance. Do not modify this parameter without OEM validation.
  final pulumi.Input<String?>? priorityValue8021ActionSMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthPercentageSMB': ?bandwidthPercentageSMB,
      'priorityValue8021ActionCluster': ?priorityValue8021ActionCluster,
      'priorityValue8021ActionSMB': ?priorityValue8021ActionSMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthPercentageSMB: pulumi.decodeOptionalInput(
        map['bandwidthPercentageSMB'],
        pulumi.decodeString,
      ),
      priorityValue8021ActionCluster: pulumi.decodeOptionalInput(
        map['priorityValue8021ActionCluster'],
        pulumi.decodeString,
      ),
      priorityValue8021ActionSMB: pulumi.decodeOptionalInput(
        map['priorityValue8021ActionSMB'],
        pulumi.decodeString,
      ),
    );
  }
}
