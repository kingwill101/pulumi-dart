// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_webpubsub_web_pub_sub_custom_certificate_args_doc}
/// The set of arguments for WebPubSubCustomCertificate.
/// {@endtemplate}
/// {@macro pulumi_webpubsub_web_pub_sub_custom_certificate_args_doc}
class const WebPubSubCustomCertificateArgs({
  /// Custom certificate name
  final pulumi.Input<String?>? certificateName,

  /// Base uri of the KeyVault that stores certificate.
  required final pulumi.Input<String> keyVaultBaseUri,

  /// Certificate secret name.
  required final pulumi.Input<String> keyVaultSecretName,

  /// Certificate secret version.
  final pulumi.Input<String?>? keyVaultSecretVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'keyVaultBaseUri': keyVaultBaseUri,
      'keyVaultSecretName': keyVaultSecretName,
      'keyVaultSecretVersion': ?keyVaultSecretVersion,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      keyVaultBaseUri: pulumi.decodeInput(
        map['keyVaultBaseUri'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeInput(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      keyVaultSecretVersion: pulumi.decodeOptionalInput(
        map['keyVaultSecretVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
