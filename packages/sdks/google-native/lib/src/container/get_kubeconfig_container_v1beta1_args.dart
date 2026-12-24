// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_container_v1beta1.dart';

/// {@template pulumi_container_v1beta1_get_kubeconfig_container_v1beta1_args_doc}
/// Arguments for getKubeconfig.
/// {@endtemplate}
/// {@macro pulumi_container_v1beta1_get_kubeconfig_container_v1beta1_args_doc}
class const GetKubeconfigContainerV1beta1Args({
  required final pulumi.Input<ClusterContainerV1beta1> self,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'__self__': self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(
        map['__self__'],
        (value) => value as ClusterContainerV1beta1,
      ),
    );
  }
}
