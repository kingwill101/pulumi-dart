// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_forwarding_config_name_server_target_response_dns_v1beta2.dart';

class const ManagedZoneForwardingConfigResponseDnsV1beta2({
  required final pulumi.Input<String> kind,

  /// List of target name servers to forward to. Cloud DNS selects the best available name server if more than one target is given.
  required final pulumi.Input<
    List<ManagedZoneForwardingConfigNameServerTargetResponseDnsV1beta2>
  >
  targetNameServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'targetNameServers':
          pulumi.Input.mapInputValue<
            List<ManagedZoneForwardingConfigNameServerTargetResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            targetNameServers,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZoneForwardingConfigNameServerTargetResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      targetNameServers: pulumi.decodeInput(
        map['targetNameServers'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZoneForwardingConfigNameServerTargetResponseDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
