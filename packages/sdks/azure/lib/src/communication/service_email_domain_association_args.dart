// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_service_email_domain_association_service_email_domain_association_args_doc}
/// The set of arguments for ServiceEmailDomainAssociation.
/// {@endtemplate}
/// {@macro pulumi_communication_service_email_domain_association_service_email_domain_association_args_doc}
class const ServiceEmailDomainAssociationArgs({
  /// The ID of the Communication Service. Changing this forces a new communication service email domain association to be created.
  required final pulumi.Input<String> communicationServiceId,

  /// The ID of the EMail Service Domain. Changing this forces a new communication service email domain association to be created.
  required final pulumi.Input<String> emailServiceDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationServiceId': communicationServiceId,
      'emailServiceDomainId': emailServiceDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationServiceId: pulumi.decodeInput(
        map['communicationServiceId'],
        pulumi.decodeString,
      ),
      emailServiceDomainId: pulumi.decodeInput(
        map['emailServiceDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
