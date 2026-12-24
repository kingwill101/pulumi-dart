// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_magic_wan_bgp_filter_profile_get_magic_wan_bgp_filter_profile_args_doc}
/// Arguments for getMagicWanBgpFilterProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_magic_wan_bgp_filter_profile_get_magic_wan_bgp_filter_profile_args_doc}
class const GetMagicWanBgpFilterProfileArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// Identifier
  required final pulumi.Input<String> profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'profileId': profileId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      profileId: pulumi.decodeInput(map['profileId'], pulumi.decodeString),
    );
  }
}
