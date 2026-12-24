// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A system service running on a compute.
class const SystemServiceResponse({
  /// Public IP address
  required final pulumi.Input<String> publicIpAddress,

  /// The type of this system service.
  required final pulumi.Input<String> systemServiceType,

  /// The version for this type.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicIpAddress': publicIpAddress,
      'systemServiceType': systemServiceType,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      systemServiceType: pulumi.decodeInput(
        map['systemServiceType'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
