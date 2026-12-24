// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_dlp_predefined_profile_get_zero_trust_dlp_predefined_profile_args_doc}
/// Arguments for getZeroTrustDlpPredefinedProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_dlp_predefined_profile_get_zero_trust_dlp_predefined_profile_args_doc}
class const GetZeroTrustDlpPredefinedProfileArgs({
  final pulumi.Input<String?>? accountId,
  required final pulumi.Input<String> profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'profileId': profileId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
    );
  }
}
