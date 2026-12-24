// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterLoadBalancerManualLbConfig({
  /// NodePort for add-ons server in the admin cluster.
  final pulumi.Input<int?>? addonsNodePort,

  /// NodePort for control plane service. The Kubernetes API server in the admin
  /// cluster is implemented as a Service of type NodePort (ex. 30968).
  final pulumi.Input<int?>? controlPlaneNodePort,

  /// NodePort for ingress service's http. The ingress service in the admin
  /// cluster is implemented as a Service of type NodePort (ex. 32527).
  final pulumi.Input<int?>? ingressHttpNodePort,

  /// NodePort for ingress service's https. The ingress service in the admin
  /// cluster is implemented as a Service of type NodePort (ex. 30139).
  final pulumi.Input<int?>? ingressHttpsNodePort,

  /// NodePort for konnectivity server service running as a sidecar in each
  /// kube-apiserver pod (ex. 30564).
  final pulumi.Input<int?>? konnectivityServerNodePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonsNodePort': ?addonsNodePort,
      'controlPlaneNodePort': ?controlPlaneNodePort,
      'ingressHttpNodePort': ?ingressHttpNodePort,
      'ingressHttpsNodePort': ?ingressHttpsNodePort,
      'konnectivityServerNodePort': ?konnectivityServerNodePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonsNodePort: pulumi.decodeOptionalInput(
        map['addonsNodePort'],
        pulumi.decodeInt,
      ),
      controlPlaneNodePort: pulumi.decodeOptionalInput(
        map['controlPlaneNodePort'],
        pulumi.decodeInt,
      ),
      ingressHttpNodePort: pulumi.decodeOptionalInput(
        map['ingressHttpNodePort'],
        pulumi.decodeInt,
      ),
      ingressHttpsNodePort: pulumi.decodeOptionalInput(
        map['ingressHttpsNodePort'],
        pulumi.decodeInt,
      ),
      konnectivityServerNodePort: pulumi.decodeOptionalInput(
        map['konnectivityServerNodePort'],
        pulumi.decodeInt,
      ),
    );
  }
}
