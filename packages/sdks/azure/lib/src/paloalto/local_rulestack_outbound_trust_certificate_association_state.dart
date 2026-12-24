// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocalRulestackOutboundTrustCertificateAssociation resources.
class const LocalRulestackOutboundTrustCertificateAssociationState({
  /// The ID of the Certificate to use as the Outbound Trust Certificate. Changing this forces a new Palo Alto Networks Rulestack Outbound Trust Certificate Association to be created.
  final pulumi.Input<String?>? certificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateId': ?certificateId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
    );
  }
}
