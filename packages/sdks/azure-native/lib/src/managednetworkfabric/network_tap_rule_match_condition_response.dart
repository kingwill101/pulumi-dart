// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_match_condition_response.dart';
import 'port_condition_response.dart';
import 'vlan_match_condition_response.dart';

/// Defines the match condition that is supported to filter the traffic.
class NetworkTapRuleMatchConditionResponse {
  /// Encapsulation Type that needs to be matched.
  final pulumi.Input<String?>? encapsulationType;

  /// IP condition that needs to be matched.
  final pulumi.Input<IpMatchConditionResponse?>? ipCondition;

  /// Defines the port condition that needs to be matched.
  final pulumi.Input<PortConditionResponse?>? portCondition;

  /// List of the protocols that need to be matched.
  final pulumi.Input<List<String>?>? protocolTypes;

  /// Vlan match condition that needs to be matched.
  final pulumi.Input<VlanMatchConditionResponse?>? vlanMatchCondition;

  /// Creates a new [NetworkTapRuleMatchConditionResponse].
  /// [encapsulationType] Encapsulation Type that needs to be matched.
  /// [ipCondition] IP condition that needs to be matched.
  /// [portCondition] Defines the port condition that needs to be matched.
  /// [protocolTypes] List of the protocols that need to be matched.
  /// [vlanMatchCondition] Vlan match condition that needs to be matched.
  new({
    pulumi.Input<String?>? encapsulationType,
    this.ipCondition,
    this.portCondition,
    this.protocolTypes,
    this.vlanMatchCondition,
  }) : encapsulationType = encapsulationType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encapsulationType': ?encapsulationType,
      'ipCondition':
          ?pulumi.Input.mapOptionalInputValue<
            IpMatchConditionResponse,
            Map<String, dynamic>
          >(ipCondition, (value) => value.toMap()),
      'portCondition':
          ?pulumi.Input.mapOptionalInputValue<
            PortConditionResponse,
            Map<String, dynamic>
          >(portCondition, (value) => value.toMap()),
      'protocolTypes': ?protocolTypes,
      'vlanMatchCondition':
          ?pulumi.Input.mapOptionalInputValue<
            VlanMatchConditionResponse,
            Map<String, dynamic>
          >(vlanMatchCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encapsulationType: pulumi.decodeOptionalInput(
        map['encapsulationType'],
        pulumi.decodeString,
      ),
      ipCondition: pulumi.decodeOptionalObjectInput(
        map['ipCondition'],
        IpMatchConditionResponse.fromMap,
      ),
      portCondition: pulumi.decodeOptionalObjectInput(
        map['portCondition'],
        PortConditionResponse.fromMap,
      ),
      protocolTypes: pulumi.decodeOptionalInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vlanMatchCondition: pulumi.decodeOptionalObjectInput(
        map['vlanMatchCondition'],
        VlanMatchConditionResponse.fromMap,
      ),
    );
  }
}
