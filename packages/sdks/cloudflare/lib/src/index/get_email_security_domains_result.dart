// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_domains_result_authorization.dart';
import 'get_email_security_domains_result_emails_processed.dart';

class const GetEmailSecurityDomainsResult({
  required final pulumi.Input<List<String>> allowedDeliveryModes,
  required final pulumi.Input<GetEmailSecurityDomainsResultAuthorization>
  authorization,
  required final pulumi.Input<String> createdAt,

  /// Available values: "none", "good", "invalid".
  required final pulumi.Input<String> dmarcStatus,
  required final pulumi.Input<String> domain,
  required final pulumi.Input<List<String>> dropDispositions,
  required final pulumi.Input<GetEmailSecurityDomainsResultEmailsProcessed>
  emailsProcessed,

  /// The mailbox folder to scan, for API-scanning domains.
  /// Available values: "AllItems", "Inbox".
  required final pulumi.Input<String> folder,

  /// Domain identifier.
  required final pulumi.Input<String> id,

  /// Available values: "Microsoft", "Google".
  required final pulumi.Input<String> inboxProvider,
  required final pulumi.Input<String> integrationId,
  required final pulumi.Input<List<String>> ipRestrictions,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  required final pulumi.Input<String> lastModified,
  required final pulumi.Input<int> lookbackHops,
  required final pulumi.Input<String> modifiedAt,
  required final pulumi.Input<String> o365TenantId,
  required final pulumi.Input<List<String>> regions,
  required final pulumi.Input<bool> requireTlsInbound,
  required final pulumi.Input<bool> requireTlsOutbound,

  /// Available values: "none", "good", "neutral", "open", "invalid".
  required final pulumi.Input<String> spfStatus,

  /// Available values: "PENDING", "ACTIVE", "FAILED", "TIMEOUT".
  required final pulumi.Input<String> status,
  required final pulumi.Input<String> transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDeliveryModes': allowedDeliveryModes,
      'authorization':
          pulumi.Input.mapInputValue<
            GetEmailSecurityDomainsResultAuthorization,
            Map<String, dynamic>
          >(authorization, (value) => value.toMap()),
      'createdAt': createdAt,
      'dmarcStatus': dmarcStatus,
      'domain': domain,
      'dropDispositions': dropDispositions,
      'emailsProcessed':
          pulumi.Input.mapInputValue<
            GetEmailSecurityDomainsResultEmailsProcessed,
            Map<String, dynamic>
          >(emailsProcessed, (value) => value.toMap()),
      'folder': folder,
      'id': id,
      'inboxProvider': inboxProvider,
      'integrationId': integrationId,
      'ipRestrictions': ipRestrictions,
      'lastModified': lastModified,
      'lookbackHops': lookbackHops,
      'modifiedAt': modifiedAt,
      'o365TenantId': o365TenantId,
      'regions': regions,
      'requireTlsInbound': requireTlsInbound,
      'requireTlsOutbound': requireTlsOutbound,
      'spfStatus': spfStatus,
      'status': status,
      'transport': transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDeliveryModes: pulumi.decodeInput(
        map['allowedDeliveryModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorization: pulumi.decodeObjectInput(
        map['authorization'],
        GetEmailSecurityDomainsResultAuthorization.fromMap,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dmarcStatus: pulumi.decodeInput(map['dmarcStatus'], pulumi.decodeString),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      dropDispositions: pulumi.decodeInput(
        map['dropDispositions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailsProcessed: pulumi.decodeObjectInput(
        map['emailsProcessed'],
        GetEmailSecurityDomainsResultEmailsProcessed.fromMap,
      ),
      folder: pulumi.decodeInput(map['folder'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inboxProvider: pulumi.decodeInput(
        map['inboxProvider'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      ipRestrictions: pulumi.decodeInput(
        map['ipRestrictions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lookbackHops: pulumi.decodeInput(map['lookbackHops'], pulumi.decodeInt),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      o365TenantId: pulumi.decodeInput(
        map['o365TenantId'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requireTlsInbound: pulumi.decodeInput(
        map['requireTlsInbound'],
        pulumi.decodeBool,
      ),
      requireTlsOutbound: pulumi.decodeInput(
        map['requireTlsOutbound'],
        pulumi.decodeBool,
      ),
      spfStatus: pulumi.decodeInput(map['spfStatus'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      transport: pulumi.decodeInput(map['transport'], pulumi.decodeString),
    );
  }
}
