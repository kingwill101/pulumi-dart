// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_private_visibility_config_gkecluster.dart';
import 'managed_zone_private_visibility_config_network.dart';

class const ManagedZonePrivateVisibilityConfig({
  /// The list of Google Kubernetes Engine clusters that can see this zone.
  final pulumi.Input<List<ManagedZonePrivateVisibilityConfigGKECluster>?>?
  gkeClusters,
  final pulumi.Input<String?>? kind,

  /// The list of VPC networks that can see this zone.
  final pulumi.Input<List<ManagedZonePrivateVisibilityConfigNetwork>?>?
  networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZonePrivateVisibilityConfigGKECluster>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigGKECluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZonePrivateVisibilityConfigNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gkeClusters: pulumi.decodeOptionalInput(
        map['gkeClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZonePrivateVisibilityConfigGKECluster.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZonePrivateVisibilityConfigNetwork.fromMap,
        ),
      ),
    );
  }
}
