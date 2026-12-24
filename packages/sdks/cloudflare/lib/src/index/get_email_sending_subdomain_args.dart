// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_sending_subdomain_get_email_sending_subdomain_args_doc}
/// Arguments for getEmailSendingSubdomain.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_sending_subdomain_get_email_sending_subdomain_args_doc}
class const GetEmailSendingSubdomainArgs({
  /// Sending subdomain identifier.
  required final pulumi.Input<String> subdomainId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subdomainId': subdomainId, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subdomainId: pulumi.decodeInput(map['subdomainId'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
