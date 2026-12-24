// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_ip_profile_filter.dart';

/// {@template pulumi_index_get_zero_trust_device_ip_profile_get_zero_trust_device_ip_profile_args_doc}
/// Arguments for getZeroTrustDeviceIpProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_ip_profile_get_zero_trust_device_ip_profile_args_doc}
class const GetZeroTrustDeviceIpProfileArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustDeviceIpProfileFilter?>? filter,
  final pulumi.Input<String?>? profileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustDeviceIpProfileFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'profileId': ?profileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustDeviceIpProfileFilter.fromMap,
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
    );
  }
}
