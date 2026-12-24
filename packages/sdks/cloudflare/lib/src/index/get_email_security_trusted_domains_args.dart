// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_trusted_domains_filter.dart';

/// {@template pulumi_index_get_email_security_trusted_domains_get_email_security_trusted_domains_args_doc}
/// Arguments for getEmailSecurityTrustedDomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_trusted_domains_get_email_security_trusted_domains_args_doc}
class const GetEmailSecurityTrustedDomainsArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetEmailSecurityTrustedDomainsFilter?>? filter,

  /// Trusted domain identifier
  final pulumi.Input<String?>? trustedDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailSecurityTrustedDomainsFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'trustedDomainId': ?trustedDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailSecurityTrustedDomainsFilter.fromMap,
      ),
      trustedDomainId: pulumi.decodeOptionalInput(
        map['trustedDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
