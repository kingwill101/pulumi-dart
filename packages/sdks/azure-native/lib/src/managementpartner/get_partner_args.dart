// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managementpartner_get_partner_args_doc}
/// Arguments for getPartner.
/// {@endtemplate}
/// {@macro pulumi_managementpartner_get_partner_args_doc}
class const GetPartnerArgs({
  /// Id of the Partner
  required final pulumi.Input<String> partnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partnerId': partnerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerId: pulumi.decodeInput(map['partnerId'], pulumi.decodeString),
    );
  }
}
