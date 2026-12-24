// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Provider resources.
class const ProviderState({
  /// The URI of the Attestation Service.
  final pulumi.Input<String?>? attestationUri,

  /// The Azure Region where the Attestation Provider should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Attestation Provider. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
  final pulumi.Input<String?>? openEnclavePolicyBase64,

  /// A valid X.509 certificate (Section 4 of [RFC4648](https://tools.ietf.org/html/rfc4648)). Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** If the `policySigningCertificateData` argument contains more than one valid X.509 certificate only the first certificate will be used.
  final pulumi.Input<String?>? policySigningCertificateData,

  /// The name of the Resource Group where the attestation provider should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies the base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
  ///
  /// &gt; **Note:** [More information on the JWT Policies can be found in this article on `learn.microsoft.com`](https://learn.microsoft.com/azure/attestation/author-sign-policy).
  final pulumi.Input<String?>? sevSnpPolicyBase64,

  /// Specifies the base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
  final pulumi.Input<String?>? sgxEnclavePolicyBase64,

  /// A mapping of tags which should be assigned to the Attestation Provider.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the base64 URI Encoded RFC 7519 JWT that should be used for the Attestation Policy.
  final pulumi.Input<String?>? tpmPolicyBase64,

  /// Trust model used for the Attestation Service.
  final pulumi.Input<String?>? trustModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestationUri': ?attestationUri,
      'location': ?location,
      'name': ?name,
      'openEnclavePolicyBase64': ?openEnclavePolicyBase64,
      'policySigningCertificateData': ?policySigningCertificateData,
      'resourceGroupName': ?resourceGroupName,
      'sevSnpPolicyBase64': ?sevSnpPolicyBase64,
      'sgxEnclavePolicyBase64': ?sgxEnclavePolicyBase64,
      'tags': ?tags,
      'tpmPolicyBase64': ?tpmPolicyBase64,
      'trustModel': ?trustModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestationUri: pulumi.decodeOptionalInput(
        map['attestationUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openEnclavePolicyBase64: pulumi.decodeOptionalInput(
        map['openEnclavePolicyBase64'],
        pulumi.decodeString,
      ),
      policySigningCertificateData: pulumi.decodeOptionalInput(
        map['policySigningCertificateData'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sevSnpPolicyBase64: pulumi.decodeOptionalInput(
        map['sevSnpPolicyBase64'],
        pulumi.decodeString,
      ),
      sgxEnclavePolicyBase64: pulumi.decodeOptionalInput(
        map['sgxEnclavePolicyBase64'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tpmPolicyBase64: pulumi.decodeOptionalInput(
        map['tpmPolicyBase64'],
        pulumi.decodeString,
      ),
      trustModel: pulumi.decodeOptionalInput(
        map['trustModel'],
        pulumi.decodeString,
      ),
    );
  }
}
