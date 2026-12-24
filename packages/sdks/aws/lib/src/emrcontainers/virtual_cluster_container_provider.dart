// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_cluster_container_provider_info.dart';

class const VirtualClusterContainerProvider({
  /// The name of the container provider that is running your EMR Containers cluster
  required final pulumi.Input<String> id,

  /// Nested list containing information about the configuration of the container provider
  required final pulumi.Input<VirtualClusterContainerProviderInfo> info,

  /// The type of the container provider
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'info':
          pulumi.Input.mapInputValue<
            VirtualClusterContainerProviderInfo,
            Map<String, dynamic>
          >(info, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      info: pulumi.decodeObjectInput(
        map['info'],
        VirtualClusterContainerProviderInfo.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
