// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIngressProfile({
  /// The IP Address the Ingress Profile is associated with.
  final pulumi.Input<String?>? ipAddress,

  /// The name of the Azure Red Hat OpenShift Cluster to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Cluster Ingress visibility. Supported values are `Public` and `Private`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'name': ?name,
      'visibility': visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      visibility: pulumi.decodeInput(map['visibility'], pulumi.decodeString),
    );
  }
}
