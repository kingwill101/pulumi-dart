// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerapp_get_environment_certificate_get_environment_certificate_args_doc}
/// Arguments for getEnvironmentCertificate.
/// {@endtemplate}
/// {@macro pulumi_containerapp_get_environment_certificate_get_environment_certificate_args_doc}
class const GetEnvironmentCertificateArgs({
  /// The ID of the Container App Environment to configure this Certificate on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// The name of the Container Apps Certificate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
