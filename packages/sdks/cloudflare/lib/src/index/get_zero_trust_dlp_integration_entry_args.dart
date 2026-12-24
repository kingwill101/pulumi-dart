// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_integration_entry_get_zero_trust_dlp_integration_entry_args_doc}
/// Arguments for getZeroTrustDlpIntegrationEntry.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_integration_entry_get_zero_trust_dlp_integration_entry_args_doc}
class const GetZeroTrustDlpIntegrationEntryArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> entryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'entryId': entryId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
    );
  }
}
