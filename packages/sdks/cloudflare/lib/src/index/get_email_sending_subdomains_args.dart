// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_sending_subdomains_get_email_sending_subdomains_args_doc}
/// Arguments for getEmailSendingSubdomains.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_sending_subdomains_get_email_sending_subdomains_args_doc}
class const GetEmailSendingSubdomainsArgs({
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxItems': ?maxItems, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
