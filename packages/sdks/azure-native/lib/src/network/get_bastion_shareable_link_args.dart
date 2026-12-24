// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bastion_shareable_link.dart';

/// {@template pulumi_network_get_bastion_shareable_link_args_doc}
/// Arguments for getBastionShareableLink.
/// {@endtemplate}
/// {@macro pulumi_network_get_bastion_shareable_link_args_doc}
class const GetBastionShareableLinkArgs({
  /// The name of the Bastion Host.
  required final pulumi.Input<String> bastionHostName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// List of VM references.
  final pulumi.Input<List<BastionShareableLink>?>? vms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bastionHostName': bastionHostName,
      'resourceGroupName': resourceGroupName,
      'vms':
          ?pulumi.Input.mapOptionalInputValue<
            List<BastionShareableLink>,
            List<Map<String, dynamic>>
          >(
            vms,
            (value) =>
                pulumi.Input.encodeList<
                  BastionShareableLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bastionHostName: pulumi.decodeInput(
        map['bastionHostName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vms: pulumi.decodeOptionalInput(
        map['vms'],
        (value) => pulumi.decodeObjectList(value, BastionShareableLink.fromMap),
      ),
    );
  }
}
