// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkInterfaceNatRuleAssociation resources.
class const NetworkInterfaceNatRuleAssociationState({
  /// The Name of the IP Configuration within the Network Interface which should be connected to the NAT Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? ipConfigurationName,

  /// The ID of the Load Balancer NAT Rule which this Network Interface which should be connected to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? natRuleId,

  /// The ID of the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkInterfaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigurationName': ?ipConfigurationName,
      'natRuleId': ?natRuleId,
      'networkInterfaceId': ?networkInterfaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigurationName: pulumi.decodeOptionalInput(
        map['ipConfigurationName'],
        pulumi.decodeString,
      ),
      natRuleId: pulumi.decodeOptionalInput(
        map['natRuleId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
