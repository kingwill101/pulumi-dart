// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrivateCloudManagementClusterNodeTypeConfig({
  /// Customized number of cores available to each node of the type.
  /// This number must always be one of 'nodeType.availableCustomCoreCounts'.
  /// If zero is provided max value from 'nodeType.availableCustomCoreCounts' will be used.
  /// This cannot be changed once the PrivateCloud is created.
  required final pulumi.Input<int> customCoreCount,

  /// The number of nodes of this type in the cluster.
  required final pulumi.Input<int> nodeCount,
  required final pulumi.Input<String> nodeTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCoreCount': customCoreCount,
      'nodeCount': nodeCount,
      'nodeTypeId': nodeTypeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCoreCount: pulumi.decodeInput(
        map['customCoreCount'],
        pulumi.decodeInt,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
      nodeTypeId: pulumi.decodeInput(map['nodeTypeId'], pulumi.decodeString),
    );
  }
}
