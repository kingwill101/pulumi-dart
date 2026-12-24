// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskDefinitionProxyConfiguration({
  /// Name of the container that will serve as the App Mesh proxy.
  required final pulumi.Input<String> containerName,

  /// Set of network configuration parameters to provide the Container Network Interface (CNI) plugin, specified a key-value mapping.
  required final pulumi.Input<Map<String, String>> properties,

  /// Proxy type. The default value is `APPMESH`. The only supported value is `APPMESH`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'properties': properties,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
