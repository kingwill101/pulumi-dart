// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNetworkProfileNatGatewayProfile({
  /// The outcome (resource IDs) of the specified arguments.
  final pulumi.Input<List<String>?>? effectiveOutboundIps,

  /// Desired outbound flow idle timeout in minutes for the managed nat gateway. Must be between `4` and `120` inclusive. Defaults to `4`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// Count of desired managed outbound IPs for the managed nat gateway. Must be between `1` and `16` inclusive.
  final pulumi.Input<int?>? managedOutboundIpCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveOutboundIps': ?effectiveOutboundIps,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'managedOutboundIpCount': ?managedOutboundIpCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveOutboundIps: pulumi.decodeOptionalInput(
        map['effectiveOutboundIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      managedOutboundIpCount: pulumi.decodeOptionalInput(
        map['managedOutboundIpCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
