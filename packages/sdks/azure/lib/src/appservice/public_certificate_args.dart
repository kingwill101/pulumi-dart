// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_public_certificate_public_certificate_args_doc}
/// The set of arguments for PublicCertificate.
/// {@endtemplate}
/// {@macro pulumi_appservice_public_certificate_public_certificate_args_doc}
class const PublicCertificateArgs({
  /// The name of the App Service. Changing this forces a new App Service Public Certificate to be created.
  required final pulumi.Input<String> appServiceName,

  /// The base64-encoded contents of the certificate. Changing this forces a new App Service Public Certificate to be created.
  required final pulumi.Input<String> blob,

  /// The location of the certificate. Possible values are `CurrentUserMy`, `LocalMachineMy` and `Unknown`. Changing this forces a new App Service Public Certificate to be created.
  required final pulumi.Input<String> certificateLocation,

  /// The name of the public certificate. Changing this forces a new App Service Public Certificate to be created.
  required final pulumi.Input<String> certificateName,

  /// The name of the Resource Group where the App Service Public Certificate should exist. Changing this forces a new App Service Public Certificate to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': appServiceName,
      'blob': blob,
      'certificateLocation': certificateLocation,
      'certificateName': certificateName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      blob: pulumi.decodeInput(map['blob'], pulumi.decodeString),
      certificateLocation: pulumi.decodeInput(
        map['certificateLocation'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
