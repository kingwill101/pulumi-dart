// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_local_rulestack_outbound_trust_certificate_association_local_rulestack_outbound_trust_certificate_association_args_doc}
/// The set of arguments for LocalRulestackOutboundTrustCertificateAssociation.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_outbound_trust_certificate_association_local_rulestack_outbound_trust_certificate_association_args_doc}
class const LocalRulestackOutboundTrustCertificateAssociationArgs({
  /// The ID of the Certificate to use as the Outbound Trust Certificate. Changing this forces a new Palo Alto Networks Rulestack Outbound Trust Certificate Association to be created.
  required final pulumi.Input<String> certificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateId': certificateId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
