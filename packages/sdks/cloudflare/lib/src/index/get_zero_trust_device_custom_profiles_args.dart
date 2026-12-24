// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_custom_profiles_get_zero_trust_device_custom_profiles_args_doc}
/// Arguments for getZeroTrustDeviceCustomProfiles.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_custom_profiles_get_zero_trust_device_custom_profiles_args_doc}
class const GetZeroTrustDeviceCustomProfilesArgs({
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter profiles by client type. When omitted, only WARP profiles are returned.
  /// Available values: "warp", "browserExtension".
  final pulumi.Input<String?>? profileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'profileType': ?profileType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      profileType: pulumi.decodeOptionalInput(
        map['profileType'],
        pulumi.decodeString,
      ),
    );
  }
}
