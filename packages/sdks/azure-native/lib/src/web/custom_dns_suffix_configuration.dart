// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Full view of the custom domain suffix configuration for ASEv3.
class const CustomDnsSuffixConfiguration({
  /// The URL referencing the Azure Key Vault certificate secret that should be used as the default SSL/TLS certificate for sites with the custom domain suffix.
  final pulumi.Input<String?>? certificateUrl,

  /// The default custom domain suffix to use for all sites deployed on the ASE.
  final pulumi.Input<String?>? dnsSuffix,

  /// The user-assigned identity to use for resolving the key vault certificate reference. If not specified, the system-assigned ASE identity will be used if available.
  final pulumi.Input<String?>? keyVaultReferenceIdentity,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateUrl': ?certificateUrl,
      'dnsSuffix': ?dnsSuffix,
      'keyVaultReferenceIdentity': ?keyVaultReferenceIdentity,
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateUrl: pulumi.decodeOptionalInput(
        map['certificateUrl'],
        pulumi.decodeString,
      ),
      dnsSuffix: pulumi.decodeOptionalInput(
        map['dnsSuffix'],
        pulumi.decodeString,
      ),
      keyVaultReferenceIdentity: pulumi.decodeOptionalInput(
        map['keyVaultReferenceIdentity'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
