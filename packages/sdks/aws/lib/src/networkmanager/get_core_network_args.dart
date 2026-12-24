// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_core_network_get_core_network_args_doc}
/// Arguments for getCoreNetwork.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_core_network_get_core_network_args_doc}
class const GetCoreNetworkArgs({
  /// ID of the core network.
  required final pulumi.Input<String> coreNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'coreNetworkId': coreNetworkId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
