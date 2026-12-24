// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoint addresses
class const EndpointsResponse({
  /// Endpoint FQDN for the HCX Cloud Manager
  required final pulumi.Input<String> hcxCloudManager,

  /// Endpoint IP for the HCX Cloud Manager
  required final pulumi.Input<String> hcxCloudManagerIp,

  /// Endpoint FQDN for the NSX-T Data Center manager
  required final pulumi.Input<String> nsxtManager,

  /// Endpoint IP for the NSX-T Data Center manager
  required final pulumi.Input<String> nsxtManagerIp,

  /// Endpoint IP for Virtual Center Server Appliance
  required final pulumi.Input<String> vcenterIp,

  /// Endpoint FQDN for Virtual Center Server Appliance
  required final pulumi.Input<String> vcsa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hcxCloudManager': hcxCloudManager,
      'hcxCloudManagerIp': hcxCloudManagerIp,
      'nsxtManager': nsxtManager,
      'nsxtManagerIp': nsxtManagerIp,
      'vcenterIp': vcenterIp,
      'vcsa': vcsa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hcxCloudManager: pulumi.decodeInput(
        map['hcxCloudManager'],
        pulumi.decodeString,
      ),
      hcxCloudManagerIp: pulumi.decodeInput(
        map['hcxCloudManagerIp'],
        pulumi.decodeString,
      ),
      nsxtManager: pulumi.decodeInput(map['nsxtManager'], pulumi.decodeString),
      nsxtManagerIp: pulumi.decodeInput(
        map['nsxtManagerIp'],
        pulumi.decodeString,
      ),
      vcenterIp: pulumi.decodeInput(map['vcenterIp'], pulumi.decodeString),
      vcsa: pulumi.decodeInput(map['vcsa'], pulumi.decodeString),
    );
  }
}
