// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_input_source_resource_configuration_eks_label_selector.dart';

class const V2InputSourceResourceConfigurationEks({
  /// Cluster ARN.
  required final pulumi.Input<String> clusterArn,

  /// Kubernetes label selector that narrows discovery to the objects whose labels match. When omitted, all supported objects in the selected namespaces are discovered. See `labelSelector` Block below.
  final pulumi.Input<V2InputSourceResourceConfigurationEksLabelSelector?>?
  labelSelector,

  /// List of Kubernetes namespaces within the EKS cluster.
  required final pulumi.Input<List<String>> namespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'labelSelector':
          ?pulumi.Input.mapOptionalInputValue<
            V2InputSourceResourceConfigurationEksLabelSelector,
            Map<String, dynamic>
          >(labelSelector, (value) => value.toMap()),
      'namespaces': namespaces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      labelSelector: pulumi.decodeOptionalObjectInput(
        map['labelSelector'],
        V2InputSourceResourceConfigurationEksLabelSelector.fromMap,
      ),
      namespaces: pulumi.decodeInput(
        map['namespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
