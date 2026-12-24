// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_certificate_spring_cloud_certificate_args_doc}
/// The set of arguments for SpringCloudCertificate.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_certificate_spring_cloud_certificate_args_doc}
class const SpringCloudCertificateArgs({
  /// The content of uploaded certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? certificateContent,

  /// Specifies whether the private key should be excluded from the Key Vault Certificate. Changing this forces a new resource to be created. Defaults to `false`.
  final pulumi.Input<bool?>? excludePrivateKey,

  /// Specifies the ID of the Key Vault Certificate resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? keyVaultCertificateId,

  /// Specifies the name of the Spring Cloud Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the resource group in which to create the Spring Cloud Certificate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the Spring Cloud Service resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateContent': ?certificateContent,
      'excludePrivateKey': ?excludePrivateKey,
      'keyVaultCertificateId': ?keyVaultCertificateId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateContent: pulumi.decodeOptionalInput(
        map['certificateContent'],
        pulumi.decodeString,
      ),
      excludePrivateKey: pulumi.decodeOptionalInput(
        map['excludePrivateKey'],
        pulumi.decodeBool,
      ),
      keyVaultCertificateId: pulumi.decodeOptionalInput(
        map['keyVaultCertificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
