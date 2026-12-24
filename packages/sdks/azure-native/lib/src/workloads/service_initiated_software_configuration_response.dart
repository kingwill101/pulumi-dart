// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'high_availability_software_configuration_response.dart';

/// The SAP Software configuration Input when the software is to be installed by service.
class const ServiceInitiatedSoftwareConfigurationResponse({
  /// The URL to the SAP Build of Materials(BOM) file.
  required final pulumi.Input<String> bomUrl,

  /// Gets or sets the HA software configuration.
  final pulumi.Input<HighAvailabilitySoftwareConfigurationResponse?>?
  highAvailabilitySoftwareConfiguration,

  /// The SAP bits storage account id.
  required final pulumi.Input<String> sapBitsStorageAccountId,

  /// The FQDN to set for the SAP system during install.
  required final pulumi.Input<String> sapFqdn,

  /// The SAP software installation Type.
  /// Expected value is 'ServiceInitiated'.
  required final pulumi.Input<String> softwareInstallationType,

  /// The software version to install.
  required final pulumi.Input<String> softwareVersion,

  /// The SSH private key.
  required final pulumi.Input<String> sshPrivateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bomUrl': bomUrl,
      'highAvailabilitySoftwareConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            HighAvailabilitySoftwareConfigurationResponse,
            Map<String, dynamic>
          >(highAvailabilitySoftwareConfiguration, (value) => value.toMap()),
      'sapBitsStorageAccountId': sapBitsStorageAccountId,
      'sapFqdn': sapFqdn,
      'softwareInstallationType': softwareInstallationType,
      'softwareVersion': softwareVersion,
      'sshPrivateKey': sshPrivateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bomUrl: pulumi.decodeInput(map['bomUrl'], pulumi.decodeString),
      highAvailabilitySoftwareConfiguration: pulumi.decodeOptionalObjectInput(
        map['highAvailabilitySoftwareConfiguration'],
        HighAvailabilitySoftwareConfigurationResponse.fromMap,
      ),
      sapBitsStorageAccountId: pulumi.decodeInput(
        map['sapBitsStorageAccountId'],
        pulumi.decodeString,
      ),
      sapFqdn: pulumi.decodeInput(map['sapFqdn'], pulumi.decodeString),
      softwareInstallationType: pulumi.decodeInput(
        map['softwareInstallationType'],
        pulumi.decodeString,
      ),
      softwareVersion: pulumi.decodeInput(
        map['softwareVersion'],
        pulumi.decodeString,
      ),
      sshPrivateKey: pulumi.decodeInput(
        map['sshPrivateKey'],
        pulumi.decodeString,
      ),
    );
  }
}
