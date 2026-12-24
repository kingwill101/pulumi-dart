// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigEndpointConfig({
  /// If true, enable http access to specific ports on the cluster from external sources. Defaults to false.
  final pulumi.Input<bool?>? enableHttpPortAccess,

  /// Output only. The map of port descriptions to URLs. Will only be populated if enableHttpPortAccess is true.
  final pulumi.Input<Map<String, String>?>? httpPorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableHttpPortAccess': ?enableHttpPortAccess,
      'httpPorts': ?httpPorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHttpPortAccess: pulumi.decodeOptionalInput(
        map['enableHttpPortAccess'],
        pulumi.decodeBool,
      ),
      httpPorts: pulumi.decodeOptionalInput(
        map['httpPorts'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
