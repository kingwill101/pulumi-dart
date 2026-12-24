// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_security_domain_email_security_domain_args_doc}
/// The set of arguments for EmailSecurityDomain.
/// {@endtemplate}
/// {@macro pulumi_index_email_security_domain_email_security_domain_args_doc}
class const EmailSecurityDomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Delivery modes to onboard the domain through.
  required final pulumi.Input<List<String>> allowedDeliveryModes,

  /// The email domain to protect.
  required final pulumi.Input<String> domain,

  /// Dispositions to drop instead of delivering, e.g. `["MALICIOUS", "SPAM"]`.
  required final pulumi.Input<List<String>> dropDispositions,

  /// The mailbox folder to scan, for API-scanning domains.
  /// Available values: "AllItems", "Inbox".
  final pulumi.Input<String?>? folder,

  /// Identifier of the CASB integration that authorizes this domain. The integration also enables API scanning, post-delivery actions, and directory sync.
  final pulumi.Input<String?>? integrationId,

  /// Source IP ranges mail is accepted from. Any other source is rejected.
  required final pulumi.Input<List<String>> ipRestrictions,

  /// Number of hops to trace back through received headers when reconstructing the original message (1-20).
  final pulumi.Input<int?>? lookbackHops,

  /// Regions that process messages for this domain, e.g. `["GLOBAL"]` or `["US"]`.
  required final pulumi.Input<List<String>> regions,

  /// Require TLS on inbound connections.
  final pulumi.Input<bool?>? requireTlsInbound,

  /// Require TLS on outbound connections.
  final pulumi.Input<bool?>? requireTlsOutbound,

  /// The mail transport hostname for MX/Inline delivery — the MX record Cloudflare delivers email to (e.g. `mx.example.com`).
  final pulumi.Input<String?>? transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'allowedDeliveryModes': allowedDeliveryModes,
      'domain': domain,
      'dropDispositions': dropDispositions,
      'folder': ?folder,
      'integrationId': ?integrationId,
      'ipRestrictions': ipRestrictions,
      'lookbackHops': ?lookbackHops,
      'regions': regions,
      'requireTlsInbound': ?requireTlsInbound,
      'requireTlsOutbound': ?requireTlsOutbound,
      'transport': ?transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      allowedDeliveryModes: pulumi.decodeInput(
        map['allowedDeliveryModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      dropDispositions: pulumi.decodeInput(
        map['dropDispositions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      integrationId: pulumi.decodeOptionalInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lookbackHops: pulumi.decodeOptionalInput(
        map['lookbackHops'],
        pulumi.decodeInt,
      ),
      regions: pulumi.decodeInput(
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
      transport: pulumi.decodeOptionalInput(
        map['transport'],
        pulumi.decodeString,
      ),
    );
  }
}
