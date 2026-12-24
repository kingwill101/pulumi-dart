// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_security_domain_authorization.dart';
import 'email_security_domain_emails_processed.dart';

/// Input properties used for looking up and filtering EmailSecurityDomain resources.
class const EmailSecurityDomainState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Delivery modes to onboard the domain through.
  final pulumi.Input<List<String>?>? allowedDeliveryModes,
  final pulumi.Input<EmailSecurityDomainAuthorization?>? authorization,
  final pulumi.Input<String?>? createdAt,

  /// Available values: "none", "good", "invalid".
  final pulumi.Input<String?>? dmarcStatus,

  /// The email domain to protect.
  final pulumi.Input<String?>? domain,

  /// Dispositions to drop instead of delivering, e.g. `["MALICIOUS", "SPAM"]`.
  final pulumi.Input<List<String>?>? dropDispositions,
  final pulumi.Input<EmailSecurityDomainEmailsProcessed?>? emailsProcessed,

  /// The mailbox folder to scan, for API-scanning domains.
  /// Available values: "AllItems", "Inbox".
  final pulumi.Input<String?>? folder,

  /// Available values: "Microsoft", "Google".
  final pulumi.Input<String?>? inboxProvider,

  /// Identifier of the CASB integration that authorizes this domain. The integration also enables API scanning, post-delivery actions, and directory sync.
  final pulumi.Input<String?>? integrationId,

  /// Source IP ranges mail is accepted from. Any other source is rejected.
  final pulumi.Input<List<String>?>? ipRestrictions,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final pulumi.Input<String?>? lastModified,

  /// Number of hops to trace back through received headers when reconstructing the original message (1-20).
  final pulumi.Input<int?>? lookbackHops,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? o365TenantId,

  /// Regions that process messages for this domain, e.g. `["GLOBAL"]` or `["US"]`.
  final pulumi.Input<List<String>?>? regions,

  /// Require TLS on inbound connections.
  final pulumi.Input<bool?>? requireTlsInbound,

  /// Require TLS on outbound connections.
  final pulumi.Input<bool?>? requireTlsOutbound,

  /// Available values: "none", "good", "neutral", "open", "invalid".
  final pulumi.Input<String?>? spfStatus,

  /// Available values: "PENDING", "ACTIVE", "FAILED", "TIMEOUT".
  final pulumi.Input<String?>? status,

  /// The mail transport hostname for MX/Inline delivery — the MX record Cloudflare delivers email to (e.g. `mx.example.com`).
  final pulumi.Input<String?>? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedDeliveryModes': ?allowedDeliveryModes,
      'authorization':
          ?pulumi.Input.mapOptionalInputValue<
            EmailSecurityDomainAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'dmarcStatus': ?dmarcStatus,
      'domain': ?domain,
      'dropDispositions': ?dropDispositions,
      'emailsProcessed':
          ?pulumi.Input.mapOptionalInputValue<
            EmailSecurityDomainEmailsProcessed,
            Map<String, dynamic>
          >(emailsProcessed, (value) => value.toMap()),
      'folder': ?folder,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowedDeliveryModes: pulumi.decodeOptionalInput(
        map['allowedDeliveryModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorization: pulumi.decodeOptionalObjectInput(
        map['authorization'],
        EmailSecurityDomainAuthorization.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dmarcStatus: pulumi.decodeOptionalInput(
        map['dmarcStatus'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      dropDispositions: pulumi.decodeOptionalInput(
        map['dropDispositions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailsProcessed: pulumi.decodeOptionalObjectInput(
        map['emailsProcessed'],
        EmailSecurityDomainEmailsProcessed.fromMap,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      inboxProvider: pulumi.decodeOptionalInput(
        map['inboxProvider'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeOptionalInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeOptionalInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lookbackHops: pulumi.decodeOptionalInput(
        map['lookbackHops'],
        pulumi.decodeInt,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      o365TenantId: pulumi.decodeOptionalInput(
        map['o365TenantId'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requireTlsInbound: pulumi.decodeOptionalInput(
        map['requireTlsInbound'],
        pulumi.decodeBool,
      ),
      requireTlsOutbound: pulumi.decodeOptionalInput(
        map['requireTlsOutbound'],
        pulumi.decodeBool,
      ),
      spfStatus: pulumi.decodeOptionalInput(
        map['spfStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
