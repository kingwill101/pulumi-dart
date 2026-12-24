// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_cluster_container_provider_info_eks_info.dart';

class const GetVirtualClusterContainerProviderInfo({
  /// Nested list containing EKS-specific information about the cluster where the EMR Containers cluster is running
  required final pulumi.Input<
    List<GetVirtualClusterContainerProviderInfoEksInfo>
  >
  eksInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eksInfos':
          pulumi.Input.mapInputValue<
            List<GetVirtualClusterContainerProviderInfoEksInfo>,
            List<Map<String, dynamic>>
          >(
            eksInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualClusterContainerProviderInfoEksInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eksInfos: pulumi.decodeInput(
        map['eksInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualClusterContainerProviderInfoEksInfo.fromMap,
        ),
      ),
    );
  }
}
