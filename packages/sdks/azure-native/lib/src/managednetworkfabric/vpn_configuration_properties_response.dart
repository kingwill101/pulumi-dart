// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fabric_option_bproperties_response.dart';
import 'vpn_configuration_properties_response_option_aproperties.dart';

/// Network and credential configuration currently applied on terminal server.
class const VpnConfigurationPropertiesResponse({
  /// Administrative state of the resource.
  required final pulumi.Input<String> administrativeState,

  /// ARM Resource ID of the Network To Network Interconnect.
  final pulumi.Input<String?>? networkToNetworkInterconnectId,

  /// option A properties
  final pulumi.Input<VpnConfigurationPropertiesResponseOptionAProperties?>?
  optionAProperties,

  /// option B properties
  final pulumi.Input<FabricOptionBPropertiesResponse?>? optionBProperties,

  /// Peering option list.
  required final pulumi.Input<String> peeringOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': administrativeState,
      'networkToNetworkInterconnectId': ?networkToNetworkInterconnectId,
      'optionAProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VpnConfigurationPropertiesResponseOptionAProperties,
            Map<String, dynamic>
          >(optionAProperties, (value) => value.toMap()),
      'optionBProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FabricOptionBPropertiesResponse,
            Map<String, dynamic>
          >(optionBProperties, (value) => value.toMap()),
      'peeringOption': peeringOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeInput(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      networkToNetworkInterconnectId: pulumi.decodeOptionalInput(
        map['networkToNetworkInterconnectId'],
        pulumi.decodeString,
      ),
      optionAProperties: pulumi.decodeOptionalObjectInput(
        map['optionAProperties'],
        VpnConfigurationPropertiesResponseOptionAProperties.fromMap,
      ),
      optionBProperties: pulumi.decodeOptionalObjectInput(
        map['optionBProperties'],
        FabricOptionBPropertiesResponse.fromMap,
      ),
      peeringOption: pulumi.decodeInput(
        map['peeringOption'],
        pulumi.decodeString,
      ),
    );
  }
}
