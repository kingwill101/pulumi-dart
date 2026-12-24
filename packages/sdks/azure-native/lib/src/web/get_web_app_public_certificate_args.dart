// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_public_certificate_args_doc}
/// Arguments for getWebAppPublicCertificate.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_public_certificate_args_doc}
class const GetWebAppPublicCertificateArgs({
  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Public certificate name.
  required final pulumi.Input<String> publicCertificateName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'publicCertificateName': publicCertificateName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicCertificateName: pulumi.decodeInput(
        map['publicCertificateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
