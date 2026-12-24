// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fabric_option_bproperties.dart';
import 'vpn_configuration_properties_option_aproperties.dart';

/// Network and credential configuration currently applied on terminal server.
class const VpnConfigurationProperties({
  /// ARM Resource ID of the Network To Network Interconnect.
  final pulumi.Input<String?>? networkToNetworkInterconnectId,

  /// option A properties
  final pulumi.Input<VpnConfigurationPropertiesOptionAProperties?>?
  optionAProperties,

  /// option B properties
  final pulumi.Input<FabricOptionBProperties?>? optionBProperties,

  /// Peering option list.
  required final pulumi.Input<dynamic> peeringOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkToNetworkInterconnectId': ?networkToNetworkInterconnectId,
      'optionAProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConfigurationPropertiesOptionAProperties,
            Map<String, dynamic>
          >(optionAProperties, (value) => value.toMap()),
      'optionBProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FabricOptionBProperties,
            Map<String, dynamic>
          >(optionBProperties, (value) => value.toMap()),
      'peeringOption': peeringOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkToNetworkInterconnectId: pulumi.decodeOptionalInput(
        map['networkToNetworkInterconnectId'],
        pulumi.decodeString,
      ),
      optionAProperties: pulumi.decodeOptionalObjectInput(
        map['optionAProperties'],
        VpnConfigurationPropertiesOptionAProperties.fromMap,
      ),
      optionBProperties: pulumi.decodeOptionalObjectInput(
        map['optionBProperties'],
        FabricOptionBProperties.fromMap,
      ),
      peeringOption: pulumi.decodeInput(map['peeringOption'], (value) => value),
    );
  }
}
