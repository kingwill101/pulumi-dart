// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_cluster_container_provider_info.dart';

class const GetVirtualClusterContainerProvider({
  /// The name of the container provider that is running your EMR Containers cluster
  required final pulumi.Input<String> id,

  /// Nested list containing information about the configuration of the container provider
  required final pulumi.Input<List<GetVirtualClusterContainerProviderInfo>>
  infos,

  /// The type of the container provider
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'infos':
          pulumi.Input.mapInputValue<
            List<GetVirtualClusterContainerProviderInfo>,
            List<Map<String, dynamic>>
          >(
            infos,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualClusterContainerProviderInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      infos: pulumi.decodeInput(
        map['infos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualClusterContainerProviderInfo.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
