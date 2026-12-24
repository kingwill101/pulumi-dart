// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies in AI Foundry where virtual network injection occurs to secure scenarios like Agents entirely within the user's private network, eliminating public internet exposure while maintaining control over network configurations and resources.
class const NetworkInjectionResponse({
  /// Specifies what features in AI Foundry network injection applies to. Currently only supports 'agent' for agent scenarios. 'none' means no network injection.
  final pulumi.Input<String?>? scenario,

  /// Specify the subnet for which your Agent Client is injected into.
  final pulumi.Input<String?>? subnetArmId,

  /// Boolean to enable Microsoft Managed Network for subnet delegation
  final pulumi.Input<bool?>? useMicrosoftManagedNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scenario': ?scenario,
      'subnetArmId': ?subnetArmId,
      'useMicrosoftManagedNetwork': ?useMicrosoftManagedNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scenario: pulumi.decodeOptionalInput(
        map['scenario'],
        pulumi.decodeString,
      ),
      subnetArmId: pulumi.decodeOptionalInput(
        map['subnetArmId'],
        pulumi.decodeString,
      ),
      useMicrosoftManagedNetwork: pulumi.decodeOptionalInput(
        map['useMicrosoftManagedNetwork'],
        pulumi.decodeBool,
      ),
    );
  }
}
