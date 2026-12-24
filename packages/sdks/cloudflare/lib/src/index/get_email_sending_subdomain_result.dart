// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEmailSendingSubdomain.
class const GetEmailSendingSubdomainResult({
  /// The date and time the destination address has been created.
  final String? created,

  /// The DKIM selector used for email signing. Wildcard rows publish the selector and sign with `d=&lt;base&gt;`.
  final String? dkimSelector,

  /// Whether a send request that includes a recipient suppressed on
  /// this subdomain drops that recipient and still delivers to the
  /// rest, instead of failing the entire request.
  final bool? dropSuppressedRecipients,

  /// Whether Email Sending is enabled on this subdomain.
  final bool? enabled,

  /// Sending subdomain identifier.
  final String? id,

  /// The date and time the destination address was last modified.
  final String? modified,

  /// The exact domain name or a leftmost wildcard such as `*.example.com`.
  final String? name,

  /// Whether sent messages from this subdomain can be previewed in the activity log.
  final bool? previewEnabled,

  /// The return-path domain used for bounce handling. Wildcard rows use `cf-bounce.&lt;base&gt;`.
  final String? returnPathDomain,

  /// Sending subdomain identifier.
  final String? subdomainId,

  /// Sending subdomain identifier.
  final String? tag,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'dkimSelector': ?dkimSelector,
      'dropSuppressedRecipients': ?dropSuppressedRecipients,
      'enabled': ?enabled,
      'id': ?id,
      'modified': ?modified,
      'name': ?name,
      'previewEnabled': ?previewEnabled,
      'returnPathDomain': ?returnPathDomain,
      'subdomainId': ?subdomainId,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      dkimSelector: pulumi.decodeOptional(
        map['dkimSelector'],
        pulumi.decodeString,
      ),
      dropSuppressedRecipients: pulumi.decodeOptional(
        map['dropSuppressedRecipients'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      previewEnabled: pulumi.decodeOptional(
        map['previewEnabled'],
        pulumi.decodeBool,
      ),
      returnPathDomain: pulumi.decodeOptional(
        map['returnPathDomain'],
        pulumi.decodeString,
      ),
      subdomainId: pulumi.decodeOptional(
        map['subdomainId'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptional(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
