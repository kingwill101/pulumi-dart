// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kube_api_server_config_service_node_port_range.dart';

class const GetClusterKubeApiServerConfig({
  /// The duration that Kubernetes events are retained.
  required final pulumi.Input<String> eventTtl,

  /// The port range for NodePort services.
  required final pulumi.Input<
    List<GetClusterKubeApiServerConfigServiceNodePortRange>
  >
  serviceNodePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTtl': eventTtl,
      'serviceNodePortRanges':
          pulumi.Input.mapInputValue<
            List<GetClusterKubeApiServerConfigServiceNodePortRange>,
            List<Map<String, dynamic>>
          >(
            serviceNodePortRanges,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeApiServerConfigServiceNodePortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTtl: pulumi.decodeInput(map['eventTtl'], pulumi.decodeString),
      serviceNodePortRanges: pulumi.decodeInput(
        map['serviceNodePortRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeApiServerConfigServiceNodePortRange.fromMap,
        ),
      ),
    );
  }
}
