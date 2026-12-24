// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkManagerConnectivityConfigurationAppliesToGroup({
  /// Whether global mesh is supported.
  required final pulumi.Input<bool> globalMeshEnabled,

  /// The group connectivity type.
  required final pulumi.Input<String> groupConnectivity,

  /// The ID of the Network Manager Network Group.
  required final pulumi.Input<String> networkGroupId,

  /// Whether hub gateway is used.
  required final pulumi.Input<bool> useHubGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalMeshEnabled': globalMeshEnabled,
      'groupConnectivity': groupConnectivity,
      'networkGroupId': networkGroupId,
      'useHubGateway': useHubGateway,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalMeshEnabled: pulumi.decodeInput(
        map['globalMeshEnabled'],
        pulumi.decodeBool,
      ),
      groupConnectivity: pulumi.decodeInput(
        map['groupConnectivity'],
        pulumi.decodeString,
      ),
      networkGroupId: pulumi.decodeInput(
        map['networkGroupId'],
        pulumi.decodeString,
      ),
      useHubGateway: pulumi.decodeInput(
        map['useHubGateway'],
        pulumi.decodeBool,
      ),
    );
  }
}
