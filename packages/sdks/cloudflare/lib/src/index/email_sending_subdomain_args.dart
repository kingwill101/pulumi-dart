// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_sending_subdomain_email_sending_subdomain_args_doc}
/// The set of arguments for EmailSendingSubdomain.
/// {@endtemplate}
/// {@macro pulumi_index_email_sending_subdomain_email_sending_subdomain_args_doc}
class const EmailSendingSubdomainArgs({
  /// Whether a send request that includes a recipient suppressed on
  /// this subdomain drops that recipient and still delivers to the
  /// rest, instead of failing the entire request.
  final pulumi.Input<bool?>? dropSuppressedRecipients,

  /// The domain name within the zone. A wildcard is allowed only as the complete leftmost label (`*.example.com`) and requires the account wildcard Email Sending entitlement. The derived Return-Path hostname, including its bounce prefix, must be at most 201 characters after ASCII conversion; wildcards use the base hostname.
  required final pulumi.Input<String> name,

  /// Whether sent messages from this subdomain can be previewed in the activity log.
  final pulumi.Input<bool?>? previewEnabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropSuppressedRecipients': ?dropSuppressedRecipients,
      'name': name,
      'previewEnabled': ?previewEnabled,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropSuppressedRecipients: pulumi.decodeOptionalInput(
        map['dropSuppressedRecipients'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      previewEnabled: pulumi.decodeOptionalInput(
        map['previewEnabled'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
