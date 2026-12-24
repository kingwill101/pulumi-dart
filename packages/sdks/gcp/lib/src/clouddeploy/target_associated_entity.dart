// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_associated_entity_anthos_cluster.dart';
import 'target_associated_entity_gke_cluster.dart';

class const TargetAssociatedEntity({
  /// Optional. Information specifying Anthos clusters as associated entities.
  final pulumi.Input<List<TargetAssociatedEntityAnthosCluster>?>?
  anthosClusters,

  /// The name for the key in the map for which this object is mapped to in the API
  required final pulumi.Input<String> entityId,

  /// Optional. Information specifying GKE clusters as associated entities.
  final pulumi.Input<List<TargetAssociatedEntityGkeCluster>?>? gkeClusters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetAssociatedEntityAnthosCluster>,
            List<Map<String, dynamic>>
          >(
            anthosClusters,
            (value) =>
                pulumi.Input.encodeList<
                  TargetAssociatedEntityAnthosCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entityId': entityId,
      'gkeClusters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetAssociatedEntityGkeCluster>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  TargetAssociatedEntityGkeCluster,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosClusters: pulumi.decodeOptionalInput(
        map['anthosClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetAssociatedEntityAnthosCluster.fromMap,
        ),
      ),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      gkeClusters: pulumi.decodeOptionalInput(
        map['gkeClusters'],
        (value) => pulumi.decodeObjectList(
          value,
          TargetAssociatedEntityGkeCluster.fromMap,
        ),
      ),
    );
  }
}
