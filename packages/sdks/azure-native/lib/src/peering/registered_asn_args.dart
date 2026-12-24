// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_peering_registered_asn_args_doc}
/// The set of arguments for RegisteredAsn.
/// {@endtemplate}
/// {@macro pulumi_peering_registered_asn_args_doc}
class const RegisteredAsnArgs({
  /// The customer's ASN from which traffic originates.
  final pulumi.Input<int?>? asn,

  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the ASN.
  final pulumi.Input<String?>? registeredAsnName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'peeringName': peeringName,
      'registeredAsnName': ?registeredAsnName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      registeredAsnName: pulumi.decodeOptionalInput(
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
