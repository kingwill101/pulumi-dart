// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_network_settings.dart';

/// The kubernetes settings information.
class const K8sSettings({
  /// The kubernetes network settings information.
  final pulumi.Input<K8sNetworkSettings?>? network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            K8sNetworkSettings,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        K8sNetworkSettings.fromMap,
      ),
    );
  }
}
