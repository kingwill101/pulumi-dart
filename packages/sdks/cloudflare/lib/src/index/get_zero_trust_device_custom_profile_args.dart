// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_custom_profile_filter.dart';

/// {@template pulumi_index_get_zero_trust_device_custom_profile_get_zero_trust_device_custom_profile_args_doc}
/// Arguments for getZeroTrustDeviceCustomProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_custom_profile_get_zero_trust_device_custom_profile_args_doc}
class const GetZeroTrustDeviceCustomProfileArgs({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustDeviceCustomProfileFilter?>? filter,
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustDeviceCustomProfileFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'policyId': ?policyId,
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
        GetZeroTrustDeviceCustomProfileFilter.fromMap,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
