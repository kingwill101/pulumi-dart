// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_global_network_get_global_network_args_doc}
/// Arguments for getGlobalNetwork.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_global_network_get_global_network_args_doc}
class const GetGlobalNetworkArgs({
  /// ID of the specific global network to retrieve.
  required final pulumi.Input<String> globalNetworkId,

  /// Map of resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'globalNetworkId': globalNetworkId, 'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
