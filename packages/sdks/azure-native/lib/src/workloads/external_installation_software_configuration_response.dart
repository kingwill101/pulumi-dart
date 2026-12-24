// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP Software configuration Input when the software is installed externally outside the service.
class const ExternalInstallationSoftwareConfigurationResponse({
  /// The resource ID of the virtual machine containing the central server instance.
  final pulumi.Input<String?>? centralServerVmId,

  /// The SAP software installation Type.
  /// Expected value is 'External'.
  required final pulumi.Input<String> softwareInstallationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'centralServerVmId': ?centralServerVmId,
      'softwareInstallationType': softwareInstallationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      centralServerVmId: pulumi.decodeOptionalInput(
        map['centralServerVmId'],
        pulumi.decodeString,
      ),
      softwareInstallationType: pulumi.decodeInput(
        map['softwareInstallationType'],
        pulumi.decodeString,
      ),
    );
  }
}
