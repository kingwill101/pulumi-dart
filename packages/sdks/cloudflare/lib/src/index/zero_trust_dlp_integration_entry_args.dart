// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dlp_integration_entry_zero_trust_dlp_integration_entry_args_doc}
/// The set of arguments for ZeroTrustDlpIntegrationEntry.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_integration_entry_zero_trust_dlp_integration_entry_args_doc}
class const ZeroTrustDlpIntegrationEntryArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> entryId,

  /// This field is not used as the owning profile.
  /// For predefined entries it is already set to a predefined profile.
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'enabled': enabled,
      'entryId': entryId,
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
