// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_default_profile_get_zero_trust_device_default_profile_args_doc}
/// Arguments for getZeroTrustDeviceDefaultProfile.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_default_profile_get_zero_trust_device_default_profile_args_doc}
class const GetZeroTrustDeviceDefaultProfileArgs({
  final pulumi.Input<String?>? accountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
    );
  }
}
