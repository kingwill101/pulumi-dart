// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_private_visibility_config_gke_cluster.dart';
import 'managed_zone_private_visibility_config_network.dart';

class const ManagedZonePrivateVisibilityConfig({
  /// The list of Google Kubernetes Engine clusters that can see this zone.
  /// Structure is documented below.
  final pulumi.Input<List<ManagedZonePrivateVisibilityConfigGkeCluster>?>?
  gkeClusters,

  /// The list of VPC networks that can see this zone. Until the provider updates to use the Terraform 0.12 SDK in a future release, you
  /// may experience issues with this resource while updating. If you've defined a `networks` block and
  /// add another `networks` block while keeping the old block, Terraform will see an incorrect diff
  /// and apply an incorrect update to the resource. If you encounter this issue, remove all `networks`
  /// blocks in an update and then apply another update adding all of them back simultaneously.
  /// Structure is documented below.
  final pulumi.Input<List<ManagedZonePrivateVisibilityConfigNetwork>?>?
  networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZonePrivateVisibilityConfigGkeCluster>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZonePrivateVisibilityConfigGkeCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          ManagedZonePrivateVisibilityConfigGkeCluster.fromMap,
        ),
      ),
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
