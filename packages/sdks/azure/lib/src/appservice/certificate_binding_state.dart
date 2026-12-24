// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CertificateBinding resources.
class const CertificateBindingState({
  /// The name of the App Service to which the certificate was bound.
  final pulumi.Input<String?>? appServiceName,

  /// The ID of the certificate to bind to the custom domain. Changing this forces a new App Service Certificate Binding to be created.
  final pulumi.Input<String?>? certificateId,

  /// The hostname of the bound certificate.
  final pulumi.Input<String?>? hostname,

  /// The ID of the Custom Domain/Hostname Binding. Changing this forces a new App Service Certificate Binding to be created.
  final pulumi.Input<String?>? hostnameBindingId,

  /// The type of certificate binding. Allowed values are `IpBasedEnabled` or `SniEnabled`. Changing this forces a new App Service Certificate Binding to be created.
  final pulumi.Input<String?>? sslState,

  /// The certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': ?appServiceName,
      'certificateId': ?certificateId,
      'hostname': ?hostname,
      'hostnameBindingId': ?hostnameBindingId,
      'sslState': ?sslState,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeOptionalInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnameBindingId: pulumi.decodeOptionalInput(
        map['hostnameBindingId'],
        pulumi.decodeString,
      ),
      sslState: pulumi.decodeOptionalInput(
        map['sslState'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
