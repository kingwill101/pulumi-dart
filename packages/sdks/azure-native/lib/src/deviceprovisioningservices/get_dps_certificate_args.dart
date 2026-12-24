// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deviceprovisioningservices_get_dps_certificate_args_doc}
/// Arguments for getDpsCertificate.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_get_dps_certificate_args_doc}
class const GetDpsCertificateArgs({
  /// Name of the certificate to retrieve.
  required final pulumi.Input<String> certificateName,

  /// Name of the provisioning service the certificate is associated with.
  required final pulumi.Input<String> provisioningServiceName,

  /// Resource group identifier.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'provisioningServiceName': provisioningServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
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
