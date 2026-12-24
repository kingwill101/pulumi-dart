// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster.dart';

/// {@template pulumi_container_v1_get_kubeconfig_args_doc}
/// Arguments for getKubeconfig.
/// {@endtemplate}
/// {@macro pulumi_container_v1_get_kubeconfig_args_doc}
class const GetKubeconfigArgs({required final pulumi.Input<Cluster> self}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'__self__': self};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as Cluster),
    );
  }
}
