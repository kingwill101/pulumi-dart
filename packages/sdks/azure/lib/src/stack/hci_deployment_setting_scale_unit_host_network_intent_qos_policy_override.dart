// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitHostNetworkIntentQosPolicyOverride({
  /// Specifies the percentage of the allocated storage traffic bandwidth. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? bandwidthPercentageSmb,

  /// Specifies the Cluster traffic priority. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? priorityValue8021ActionCluster,

  /// Specifies the Priority Flow Control where Data Center Bridging (DCB) is used. This parameter should only be modified based on your OEM guidance. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? priorityValue8021ActionSmb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthPercentageSmb': ?bandwidthPercentageSmb,
      'priorityValue8021ActionCluster': ?priorityValue8021ActionCluster,
      'priorityValue8021ActionSmb': ?priorityValue8021ActionSmb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthPercentageSmb: pulumi.decodeOptionalInput(
        map['bandwidthPercentageSmb'],
        pulumi.decodeString,
      ),
      priorityValue8021ActionCluster: pulumi.decodeOptionalInput(
        map['priorityValue8021ActionCluster'],
        pulumi.decodeString,
      ),
      priorityValue8021ActionSmb: pulumi.decodeOptionalInput(
        map['priorityValue8021ActionSmb'],
        pulumi.decodeString,
      ),
    );
  }
}
