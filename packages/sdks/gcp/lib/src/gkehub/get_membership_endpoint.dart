// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_membership_endpoint_gke_cluster.dart';

class const GetMembershipEndpoint({
  /// If this Membership is a Kubernetes API server hosted on GKE, this is a self link to its GCP resource.
  required final pulumi.Input<List<GetMembershipEndpointGkeCluster>>
  gkeClusters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gkeClusters':
          pulumi.Input.mapInputValue<
            List<GetMembershipEndpointGkeCluster>,
            List<Map<String, dynamic>>
          >(
            gkeClusters,
            (value) =>
                pulumi.Input.encodeList<
                  GetMembershipEndpointGkeCluster,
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
          GetMembershipEndpointGkeCluster.fromMap,
        ),
      ),
    );
  }
}
