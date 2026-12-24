import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the network to peer with the VMware Engine network.
enum NetworkPeeringPeerNetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  peerNetworkTypeUnspecified("PEER_NETWORK_TYPE_UNSPECIFIED"),
  standard("STANDARD"),
  vmwareEngineNetwork("VMWARE_ENGINE_NETWORK"),
  privateServicesAccess("PRIVATE_SERVICES_ACCESS"),
  netappCloudVolumes("NETAPP_CLOUD_VOLUMES"),
  thirdPartyService("THIRD_PARTY_SERVICE"),
  dellPowerscale("DELL_POWERSCALE");

  static NetworkPeeringPeerNetworkType fromValue(String value) =>
      switch (value) {
        "PEER_NETWORK_TYPE_UNSPECIFIED" => .peerNetworkTypeUnspecified,
        "STANDARD" => .standard,
        "VMWARE_ENGINE_NETWORK" => .vmwareEngineNetwork,
        "PRIVATE_SERVICES_ACCESS" => .privateServicesAccess,
        "NETAPP_CLOUD_VOLUMES" => .netappCloudVolumes,
        "THIRD_PARTY_SERVICE" => .thirdPartyService,
        "DELL_POWERSCALE" => .dellPowerscale,
        _ => throw ArgumentError(
          'Unknown NetworkPeeringPeerNetworkType value: $value',
        ),
      };
}
