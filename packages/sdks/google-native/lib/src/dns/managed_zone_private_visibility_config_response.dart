// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_private_visibility_config_gkecluster_response.dart';
import 'managed_zone_private_visibility_config_network_response.dart';

class const ManagedZonePrivateVisibilityConfigResponse({
  /// The list of Google Kubernetes Engine clusters that can see this zone.
  required final pulumi.Input<
    List<ManagedZonePrivateVisibilityConfigGKEClusterResponse>
  >
  gkeClusters,
  required final pulumi.Input<String> kind,

  /// The list of VPC networks that can see this zone.
  required final pulumi.Input<
    List<ManagedZonePrivateVisibilityConfigNetworkResponse>
  >
  networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusters':
          pulumi.Input.mapInputValue<
            List<ManagedZonePrivateVisibilityConfigGKEClusterResponse>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigGKEClusterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'networks':
          pulumi.Input.mapInputValue<
            List<ManagedZonePrivateVisibilityConfigNetworkResponse>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigNetworkResponse,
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
          ManagedZonePrivateVisibilityConfigGKEClusterResponse.fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZonePrivateVisibilityConfigNetworkResponse.fromMap,
        ),
      ),
    );
  }
}
