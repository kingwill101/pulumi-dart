// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailSendingSubdomain resources.
class const EmailSendingSubdomainState({
  /// The date and time the destination address has been created.
  final pulumi.Input<String?>? created,

  /// The DKIM selector used for email signing. Wildcard rows publish the selector and sign with `d=&lt;base&gt;`.
  final pulumi.Input<String?>? dkimSelector,

  /// Whether a send request that includes a recipient suppressed on
  /// this subdomain drops that recipient and still delivers to the
  /// rest, instead of failing the entire request.
  final pulumi.Input<bool?>? dropSuppressedRecipients,

  /// Whether Email Sending is enabled on this subdomain.
  final pulumi.Input<bool?>? enabled,

  /// The date and time the destination address was last modified.
  final pulumi.Input<String?>? modified,

  /// The domain name within the zone. A wildcard is allowed only as the complete leftmost label (`*.example.com`) and requires the account wildcard Email Sending entitlement. The derived Return-Path hostname, including its bounce prefix, must be at most 201 characters after ASCII conversion; wildcards use the base hostname.
  final pulumi.Input<String?>? name,

  /// Whether sent messages from this subdomain can be previewed in the activity log.
  final pulumi.Input<bool?>? previewEnabled,

  /// The return-path domain used for bounce handling. Wildcard rows use `cf-bounce.&lt;base&gt;`.
  final pulumi.Input<String?>? returnPathDomain,

  /// Sending subdomain identifier.
  final pulumi.Input<String?>? tag,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'dkimSelector': ?dkimSelector,
      'dropSuppressedRecipients': ?dropSuppressedRecipients,
      'enabled': ?enabled,
      'modified': ?modified,
      'name': ?name,
      'previewEnabled': ?previewEnabled,
      'returnPathDomain': ?returnPathDomain,
      'tag': ?tag,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      dkimSelector: pulumi.decodeOptionalInput(
        map['dkimSelector'],
        pulumi.decodeString,
      ),
      dropSuppressedRecipients: pulumi.decodeOptionalInput(
        map['dropSuppressedRecipients'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previewEnabled: pulumi.decodeOptionalInput(
        map['previewEnabled'],
        pulumi.decodeBool,
      ),
      returnPathDomain: pulumi.decodeOptionalInput(
        map['returnPathDomain'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
