// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_private_visibility_config_gkecluster_response_dns_v1beta2.dart';
import 'managed_zone_private_visibility_config_network_response_dns_v1beta2.dart';

class const ManagedZonePrivateVisibilityConfigResponseDnsV1beta2({
  /// The list of Google Kubernetes Engine clusters that can see this zone.
  required final pulumi.Input<
    List<ManagedZonePrivateVisibilityConfigGKEClusterResponseDnsV1beta2>
  >
  gkeClusters,
  required final pulumi.Input<String> kind,

  /// The list of VPC networks that can see this zone.
  required final pulumi.Input<
    List<ManagedZonePrivateVisibilityConfigNetworkResponseDnsV1beta2>
  >
  networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusters':
          pulumi.Input.mapInputValue<
            List<
              ManagedZonePrivateVisibilityConfigGKEClusterResponseDnsV1beta2
            >,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigGKEClusterResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'networks':
          pulumi.Input.mapInputValue<
            List<ManagedZonePrivateVisibilityConfigNetworkResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigNetworkResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusters: pulumi.decodeInput(
        map['gkeClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZonePrivateVisibilityConfigGKEClusterResponseDnsV1beta2
              .fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZonePrivateVisibilityConfigNetworkResponseDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
