// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_get_global_networks_get_global_networks_args_doc}
/// Arguments for getGlobalNetworks.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_get_global_networks_get_global_networks_args_doc}
class const GetGlobalNetworksArgs({
  /// Restricts the list to the global networks with these tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
