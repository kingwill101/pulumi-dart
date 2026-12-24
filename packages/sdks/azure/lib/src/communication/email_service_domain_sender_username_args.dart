// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_email_service_domain_sender_username_email_service_domain_sender_username_args_doc}
/// The set of arguments for EmailServiceDomainSenderUsername.
/// {@endtemplate}
/// {@macro pulumi_communication_email_service_domain_sender_username_email_service_domain_sender_username_args_doc}
class const EmailServiceDomainSenderUsernameArgs({
  /// The display name for the Email Communication Service Domain Sender Username resource.
  final pulumi.Input<String?>? displayName,

  /// The ID of the Email Communication Service Domain resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> emailServiceDomainId,

  /// The name of the Email Communication Service Domain Sender Username resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'emailServiceDomainId': emailServiceDomainId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      emailServiceDomainId: pulumi.decodeInput(
        map['emailServiceDomainId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
