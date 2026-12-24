// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_ipconfiguration_response.dart';

/// Kubernetes node info
class const NodeInfoResponse({
  /// IP Configuration of the Kubernetes node.
  final pulumi.Input<List<KubernetesIPConfigurationResponse>?>? ipConfiguration,

  /// Node name.
  required final pulumi.Input<String> name,

  /// Node type - Master/Worker
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            List<KubernetesIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfiguration,
            (value) =>
                pulumi.Input.encodeList<
                  KubernetesIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfiguration: pulumi.decodeOptionalInput(
        map['ipConfiguration'],
        (value) => pulumi.decodeObjectList(
          value,
          KubernetesIPConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
