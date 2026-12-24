// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_domain_authorization.dart';
import 'get_email_security_domain_emails_processed.dart';
import 'get_email_security_domain_filter.dart';

/// Result data returned by getEmailSecurityDomain.
class const GetEmailSecurityDomainResult({
  /// Identifier.
  final String? accountId,
  final List<String>? allowedDeliveryModes,
  final GetEmailSecurityDomainAuthorization? authorization,
  final String? createdAt,

  /// Available values: "none", "good", "invalid".
  final String? dmarcStatus,
  final String? domain,

  /// Domain identifier.
  final String? domainId,
  final List<String>? dropDispositions,
  final GetEmailSecurityDomainEmailsProcessed? emailsProcessed,
  final GetEmailSecurityDomainFilter? filter,

  /// The mailbox folder to scan, for API-scanning domains.
  /// Available values: "AllItems", "Inbox".
  final String? folder,

  /// Domain identifier.
  final String? id,

  /// Available values: "Microsoft", "Google".
  final String? inboxProvider,
  final String? integrationId,
  final List<String>? ipRestrictions,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final String? lastModified,
  final int? lookbackHops,
  final String? modifiedAt,
  final String? o365TenantId,
  final List<String>? regions,
  final bool? requireTlsInbound,
  final bool? requireTlsOutbound,

  /// Available values: "none", "good", "neutral", "open", "invalid".
  final String? spfStatus,

  /// Available values: "PENDING", "ACTIVE", "FAILED", "TIMEOUT".
  final String? status,
  final String? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedDeliveryModes': ?allowedDeliveryModes,
      'authorization': ?authorization?.toMap(),
      'createdAt': ?createdAt,
      'dmarcStatus': ?dmarcStatus,
      'domain': ?domain,
      'domainId': ?domainId,
      'dropDispositions': ?dropDispositions,
      'emailsProcessed': ?emailsProcessed?.toMap(),
      'filter': ?filter?.toMap(),
      'folder': ?folder,
      'id': ?id,
      'inboxProvider': ?inboxProvider,
      'integrationId': ?integrationId,
      'ipRestrictions': ?ipRestrictions,
      'lastModified': ?lastModified,
      'lookbackHops': ?lookbackHops,
      'modifiedAt': ?modifiedAt,
      'o365TenantId': ?o365TenantId,
      'regions': ?regions,
      'requireTlsInbound': ?requireTlsInbound,
      'requireTlsOutbound': ?requireTlsOutbound,
      'spfStatus': ?spfStatus,
      'status': ?status,
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowedDeliveryModes: pulumi.decodeOptional(
        map['allowedDeliveryModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorization: pulumi.decodeNullableObject(
        map['authorization'],
        GetEmailSecurityDomainAuthorization.fromMap,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dmarcStatus: pulumi.decodeOptional(
        map['dmarcStatus'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      domainId: pulumi.decodeOptional(map['domainId'], pulumi.decodeString),
      dropDispositions: pulumi.decodeOptional(
        map['dropDispositions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailsProcessed: pulumi.decodeNullableObject(
        map['emailsProcessed'],
        GetEmailSecurityDomainEmailsProcessed.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailSecurityDomainFilter.fromMap,
      ),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboxProvider: pulumi.decodeOptional(
        map['inboxProvider'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeOptional(
        map['integrationId'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeOptional(
        map['ipRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lookbackHops: pulumi.decodeOptional(
        map['lookbackHops'],
        pulumi.decodeInt,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      o365TenantId: pulumi.decodeOptional(
        map['o365TenantId'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requireTlsInbound: pulumi.decodeOptional(
        map['requireTlsInbound'],
        pulumi.decodeBool,
      ),
      requireTlsOutbound: pulumi.decodeOptional(
        map['requireTlsOutbound'],
        pulumi.decodeBool,
      ),
      spfStatus: pulumi.decodeOptional(map['spfStatus'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      transport: pulumi.decodeOptional(map['transport'], pulumi.decodeString),
    );
  }
}
