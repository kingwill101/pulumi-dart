// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_nic_detail_response.dart';
import 'host_network_hci_edge_device_response.dart';
import 'switch_detail_response.dart';

/// The network profile of a device.
class const HciNetworkProfileResponse({
  /// HostNetwork config to deploy AzureStackHCI Cluster.
  required final pulumi.Input<HostNetworkHciEdgeDeviceResponse> hostNetwork,

  /// List of NIC Details of device.
  required final pulumi.Input<List<HciNicDetailResponse>> nicDetails,

  /// List of switch details for edge device.
  required final pulumi.Input<List<SwitchDetailResponse>> switchDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostNetwork':
          pulumi.Input.mapInputValue<
            HostNetworkHciEdgeDeviceResponse,
            Map<String, dynamic>
          >(hostNetwork, (value) => value.toMap()),
      'nicDetails':
          pulumi.Input.mapInputValue<
            List<HciNicDetailResponse>,
            List<Map<String, dynamic>>
          >(
            nicDetails,
            (value) =>
                pulumi.Input.encodeList<
                  HciNicDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'switchDetails':
          pulumi.Input.mapInputValue<
            List<SwitchDetailResponse>,
            List<Map<String, dynamic>>
          >(
            switchDetails,
            (value) =>
                pulumi.Input.encodeList<
                  SwitchDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostNetwork: pulumi.decodeObjectInput(
        map['hostNetwork'],
        HostNetworkHciEdgeDeviceResponse.fromMap,
      ),
      nicDetails: pulumi.decodeInput(
        map['nicDetails'],
        (value) => pulumi.decodeObjectList(value, HciNicDetailResponse.fromMap),
      ),
      switchDetails: pulumi.decodeInput(
        map['switchDetails'],
        (value) => pulumi.decodeObjectList(value, SwitchDetailResponse.fromMap),
      ),
    );
  }
}
