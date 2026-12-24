// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iptag_response.dart';
import 'port_range_response.dart';

/// Network settings of an agent pool.
class const AgentPoolNetworkProfileResponse({
  /// The port ranges that are allowed to access. The specified ranges are allowed to overlap.
  final pulumi.Input<List<PortRangeResponse>?>? allowedHostPorts,

  /// The IDs of the application security groups which agent pool will associate when created.
  final pulumi.Input<List<String>?>? applicationSecurityGroups,

  /// IPTags of instance-level public IPs.
  final pulumi.Input<List<IPTagResponse>?>? nodePublicIPTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedHostPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<PortRangeResponse>,
            List<Map<String, dynamic>>
          >(
            allowedHostPorts,
            (value) =>
                pulumi.Input.encodeList<
                  PortRangeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSecurityGroups': ?applicationSecurityGroups,
      'nodePublicIPTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPTagResponse>,
            List<Map<String, dynamic>>
          >(
            nodePublicIPTags,
            (value) =>
                pulumi.Input.encodeList<IPTagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedHostPorts: pulumi.decodeOptionalInput(
        map['allowedHostPorts'],
        (value) => pulumi.decodeObjectList(value, PortRangeResponse.fromMap),
      ),
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodePublicIPTags: pulumi.decodeOptionalInput(
        map['nodePublicIPTags'],
        (value) => pulumi.decodeObjectList(value, IPTagResponse.fromMap),
      ),
    );
  }
}
