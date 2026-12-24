// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_certificate_binding_certificate_binding_args_doc}
/// The set of arguments for CertificateBinding.
/// {@endtemplate}
/// {@macro pulumi_appservice_certificate_binding_certificate_binding_args_doc}
class const CertificateBindingArgs({
  /// The ID of the certificate to bind to the custom domain. Changing this forces a new App Service Certificate Binding to be created.
  required final pulumi.Input<String> certificateId,

  /// The ID of the Custom Domain/Hostname Binding. Changing this forces a new App Service Certificate Binding to be created.
  required final pulumi.Input<String> hostnameBindingId,

  /// The type of certificate binding. Allowed values are `IpBasedEnabled` or `SniEnabled`. Changing this forces a new App Service Certificate Binding to be created.
  required final pulumi.Input<String> sslState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': certificateId,
      'hostnameBindingId': hostnameBindingId,
      'sslState': sslState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      hostnameBindingId: pulumi.decodeInput(
        map['hostnameBindingId'],
        pulumi.decodeString,
      ),
      sslState: pulumi.decodeInput(map['sslState'], pulumi.decodeString),
    );
  }
}
