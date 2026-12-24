// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_ip_profiles_get_zero_trust_device_ip_profiles_args_doc}
/// Arguments for getZeroTrustDeviceIpProfiles.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_ip_profiles_get_zero_trust_device_ip_profiles_args_doc}
class const GetZeroTrustDeviceIpProfilesArgs({
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The number of IP profiles to return per page.
  final pulumi.Input<int?>? perPage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'perPage': ?perPage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeInt),
    );
  }
}
