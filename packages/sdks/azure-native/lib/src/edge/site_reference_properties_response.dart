// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Site Reference Properties
class const SiteReferencePropertiesResponse({
  /// Provisioning State
  required final pulumi.Input<String> provisioningState,

  /// Azure Resource ID for Site
  required final pulumi.Input<String> siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'siteId': siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
    );
  }
}
