// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_cluster_container_provider_info_eks_info.dart';

class const VirtualClusterContainerProviderInfo({
  /// Nested list containing EKS-specific information about the cluster where the EMR Containers cluster is running
  required final pulumi.Input<VirtualClusterContainerProviderInfoEksInfo>
  eksInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eksInfo':
          pulumi.Input.mapInputValue<
            VirtualClusterContainerProviderInfoEksInfo,
            Map<String, dynamic>
          >(eksInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eksInfo: pulumi.decodeObjectInput(
        map['eksInfo'],
        VirtualClusterContainerProviderInfoEksInfo.fromMap,
      ),
    );
  }
}
