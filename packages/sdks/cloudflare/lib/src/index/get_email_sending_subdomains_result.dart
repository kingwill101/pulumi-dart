// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSendingSubdomainsResult({
  /// The date and time the destination address has been created.
  required final pulumi.Input<String> created,

  /// The DKIM selector used for email signing. Wildcard rows publish the selector and sign with `d=&lt;base&gt;`.
  required final pulumi.Input<String> dkimSelector,

  /// Whether a send request that includes a recipient suppressed on
  /// this subdomain drops that recipient and still delivers to the
  /// rest, instead of failing the entire request.
  required final pulumi.Input<bool> dropSuppressedRecipients,

  /// Whether Email Sending is enabled on this subdomain.
  required final pulumi.Input<bool> enabled,

  /// Sending subdomain identifier.
  required final pulumi.Input<String> id,

  /// The date and time the destination address was last modified.
  required final pulumi.Input<String> modified,

  /// The exact domain name or a leftmost wildcard such as `*.example.com`.
  required final pulumi.Input<String> name,

  /// Whether sent messages from this subdomain can be previewed in the activity log.
  required final pulumi.Input<bool> previewEnabled,

  /// The return-path domain used for bounce handling. Wildcard rows use `cf-bounce.&lt;base&gt;`.
  required final pulumi.Input<String> returnPathDomain,

  /// Sending subdomain identifier.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'dkimSelector': dkimSelector,
      'dropSuppressedRecipients': dropSuppressedRecipients,
      'enabled': enabled,
      'id': id,
      'modified': modified,
      'name': name,
      'previewEnabled': previewEnabled,
      'returnPathDomain': returnPathDomain,
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      dkimSelector: pulumi.decodeInput(
        map['dkimSelector'],
        pulumi.decodeString,
      ),
      dropSuppressedRecipients: pulumi.decodeInput(
        map['dropSuppressedRecipients'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      previewEnabled: pulumi.decodeInput(
        map['previewEnabled'],
        pulumi.decodeBool,
      ),
      returnPathDomain: pulumi.decodeInput(
        map['returnPathDomain'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
