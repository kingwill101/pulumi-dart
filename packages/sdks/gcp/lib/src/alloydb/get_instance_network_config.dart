// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_network_config_authorized_external_network.dart';

class const GetInstanceNetworkConfig({
  /// Name of the allocated IP range for the private IP AlloyDB instance, for example: "google-managed-services-default".
  /// If set, the instance IPs will be created from this allocated range and will override the IP range used by the parent cluster.
  /// The range name must comply with RFC 1035. Specifically, the name must be 1-63 characters long and match the regular expression a-z?.
  required final pulumi.Input<String> allocatedIpRangeOverride,

  /// A list of external networks authorized to access this instance. This
  /// field is only allowed to be set when 'enable_public_ip' is set to
  /// true.
  required final pulumi.Input<
    List<GetInstanceNetworkConfigAuthorizedExternalNetwork>
  >
  authorizedExternalNetworks,

  /// Enabling outbound public ip for the instance.
  required final pulumi.Input<bool> enableOutboundPublicIp,

  /// Enabling public ip for the instance. If a user wishes to disable this,
  /// please also clear the list of the authorized external networks set on
  /// the same instance.
  required final pulumi.Input<bool> enablePublicIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedIpRangeOverride': allocatedIpRangeOverride,
      'authorizedExternalNetworks':
          pulumi.Input.mapInputValue<
            List<GetInstanceNetworkConfigAuthorizedExternalNetwork>,
            List<Map<String, dynamic>>
          >(
            authorizedExternalNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceNetworkConfigAuthorizedExternalNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableOutboundPublicIp': enableOutboundPublicIp,
      'enablePublicIp': enablePublicIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedIpRangeOverride: pulumi.decodeInput(
        map['allocatedIpRangeOverride'],
        pulumi.decodeString,
      ),
      authorizedExternalNetworks: pulumi.decodeInput(
        map['authorizedExternalNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceNetworkConfigAuthorizedExternalNetwork.fromMap,
        ),
      ),
      enableOutboundPublicIp: pulumi.decodeInput(
        map['enableOutboundPublicIp'],
        pulumi.decodeBool,
      ),
      enablePublicIp: pulumi.decodeInput(
        map['enablePublicIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
