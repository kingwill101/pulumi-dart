// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_forwarding_config_name_server_target_dns_v1beta2.dart';

class const ManagedZoneForwardingConfigDnsV1beta2({
  final pulumi.Input<String?>? kind,

  /// List of target name servers to forward to. Cloud DNS selects the best available name server if more than one target is given.
  final pulumi.Input<
    List<ManagedZoneForwardingConfigNameServerTargetDnsV1beta2>?
  >?
  targetNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'targetNameServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZoneForwardingConfigNameServerTargetDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            targetNameServers,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZoneForwardingConfigNameServerTargetDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      targetNameServers: pulumi.decodeOptionalInput(
        map['targetNameServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZoneForwardingConfigNameServerTargetDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
