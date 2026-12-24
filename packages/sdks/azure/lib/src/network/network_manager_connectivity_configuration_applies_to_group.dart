// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkManagerConnectivityConfigurationAppliesToGroup({
  /// Indicates whether to global mesh is supported for this group. Possible values are `true` and `false`.
  ///
  /// &gt; **Note:** A group can be global only if the `groupConnectivity` is `DirectlyConnected`.
  final pulumi.Input<bool?>? globalMeshEnabled,

  /// Specifies the group connectivity type. Possible values are `None` and `DirectlyConnected`.
  required final pulumi.Input<String> groupConnectivity,

  /// Specifies the resource ID of Network Group which the configuration applies to.
  required final pulumi.Input<String> networkGroupId,

  /// Indicates whether the hub gateway is used. Possible values are `true` and `false`.
  final pulumi.Input<bool?>? useHubGateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalMeshEnabled': ?globalMeshEnabled,
      'groupConnectivity': groupConnectivity,
      'networkGroupId': networkGroupId,
      'useHubGateway': ?useHubGateway,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalMeshEnabled: pulumi.decodeOptionalInput(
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
      useHubGateway: pulumi.decodeOptionalInput(
        map['useHubGateway'],
        pulumi.decodeBool,
      ),
    );
  }
}
