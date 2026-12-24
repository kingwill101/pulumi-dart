// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_server_trust_certificate_args_doc}
/// The set of arguments for ServerTrustCertificate.
/// {@endtemplate}
/// {@macro pulumi_sql_server_trust_certificate_args_doc}
class const ServerTrustCertificateArgs({
  /// Name of of the certificate to upload.
  final pulumi.Input<String?>? certificateName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The certificate public blob
  final pulumi.Input<String?>? publicBlob,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'managedInstanceName': managedInstanceName,
      'publicBlob': ?publicBlob,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      publicBlob: pulumi.decodeOptionalInput(
        map['publicBlob'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
