// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerapp_environment_custom_domain_environment_custom_domain_args_doc}
/// The set of arguments for EnvironmentCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_containerapp_environment_custom_domain_environment_custom_domain_args_doc}
class const EnvironmentCustomDomainArgs({
  /// The bundle of Private Key and Certificate for the Custom DNS Suffix as a base64 encoded PFX or PEM.
  required final pulumi.Input<String> certificateBlobBase64,

  /// The password for the Certificate bundle.
  required final pulumi.Input<String> certificatePassword,

  /// The ID of the Container Apps Managed Environment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// Custom DNS Suffix for the Container App Environment.
  required final pulumi.Input<String> dnsSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateBlobBase64': certificateBlobBase64,
      'certificatePassword': certificatePassword,
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'dnsSuffix': dnsSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateBlobBase64: pulumi.decodeInput(
        map['certificateBlobBase64'],
        pulumi.decodeString,
      ),
      certificatePassword: pulumi.decodeInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      dnsSuffix: pulumi.decodeInput(map['dnsSuffix'], pulumi.decodeString),
    );
  }
}
