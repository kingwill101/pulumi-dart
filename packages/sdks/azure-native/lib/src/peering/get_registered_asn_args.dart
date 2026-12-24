// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_get_registered_asn_args_doc}
/// Arguments for getRegisteredAsn.
/// {@endtemplate}
/// {@macro pulumi_peering_get_registered_asn_args_doc}
class const GetRegisteredAsnArgs({
  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the registered ASN.
  required final pulumi.Input<String> registeredAsnName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peeringName': peeringName,
      'registeredAsnName': registeredAsnName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      registeredAsnName: pulumi.decodeInput(
        map['registeredAsnName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
