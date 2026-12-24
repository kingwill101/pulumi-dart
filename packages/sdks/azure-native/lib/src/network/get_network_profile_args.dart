// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_profile_args_doc}
/// Arguments for getNetworkProfile.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_profile_args_doc}
class const GetNetworkProfileArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the public IP prefix.
  required final pulumi.Input<String> networkProfileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'networkProfileName': networkProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      networkProfileName: pulumi.decodeInput(
        map['networkProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
