// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_device_default_profile_certificates_zero_trust_device_default_profile_certificates_args_doc}
/// The set of arguments for ZeroTrustDeviceDefaultProfileCertificates.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_default_profile_certificates_zero_trust_device_default_profile_certificates_args_doc}
class const ZeroTrustDeviceDefaultProfileCertificatesArgs({
  /// The current status of the device policy certificate provisioning feature for WARP clients.
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
