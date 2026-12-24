// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_properties.dart';

/// {@template pulumi_deviceprovisioningservices_dps_certificate_args_doc}
/// The set of arguments for DpsCertificate.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_dps_certificate_args_doc}
class const DpsCertificateArgs({
  /// The name of the certificate create or update.
  final pulumi.Input<String?>? certificateName,

  /// properties of a certificate
  final pulumi.Input<CertificateProperties?>? properties,

  /// The name of the provisioning service.
  required final pulumi.Input<String> provisioningServiceName,

  /// Resource group identifier.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'provisioningServiceName': provisioningServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CertificateProperties.fromMap,
      ),
      provisioningServiceName: pulumi.decodeInput(
        map['provisioningServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
