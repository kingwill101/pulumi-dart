// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_machine_nic_detail_response.dart';
import 'switch_detail_response.dart';

/// NetworkProfile of edge machine.
class const EdgeMachineNetworkProfileResponse({
  /// List of Network Interface Card (NIC) Details of edge machine.
  required final pulumi.Input<List<EdgeMachineNicDetailResponse>> nicDetails,

  /// List of switch Details of edge machine.
  required final pulumi.Input<List<SwitchDetailResponse>> switchDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nicDetails':
          pulumi.Input.mapInputValue<
            List<EdgeMachineNicDetailResponse>,
            List<Map<String, dynamic>>
          >(
            nicDetails,
            (value) =>
                pulumi.Input.encodeList<
                  EdgeMachineNicDetailResponse,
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
      nicDetails: pulumi.decodeInput(
        map['nicDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          EdgeMachineNicDetailResponse.fromMap,
        ),
      ),
      switchDetails: pulumi.decodeInput(
        map['switchDetails'],
        (value) => pulumi.decodeObjectList(value, SwitchDetailResponse.fromMap),
      ),
    );
  }
}
