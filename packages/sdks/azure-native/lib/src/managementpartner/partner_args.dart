// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managementpartner_partner_args_doc}
/// The set of arguments for Partner.
/// {@endtemplate}
/// {@macro pulumi_managementpartner_partner_args_doc}
class const PartnerArgs({
  /// Id of the Partner
  final pulumi.Input<String?>? partnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partnerId': ?partnerId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerId: pulumi.decodeOptionalInput(
        map['partnerId'],
        pulumi.decodeString,
      ),
    );
  }
}
