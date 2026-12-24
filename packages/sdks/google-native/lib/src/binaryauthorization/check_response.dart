// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_allowlist_response.dart';
import 'image_freshness_check_response.dart';
import 'simple_signing_attestation_check_response.dart';
import 'slsa_check_response.dart';
import 'trusted_directory_check_response.dart';
import 'vulnerability_check_response.dart';

/// A single check to perform against a Pod. Checks are grouped into `CheckSet` objects, which are defined by the top-level policy.
class const CheckResponse({
  /// Optional. A special-case check that always denies. Note that this still only applies when the scope of the `CheckSet` applies and the image isn't exempted by an image allowlist. This check is primarily useful for testing, or to set the default behavior for all unmatched scopes to "deny".
  required final pulumi.Input<bool> alwaysDeny,

  /// Optional. A user-provided name for this check. This field has no effect on the policy evaluation behavior except to improve readability of messages in evaluation results.
  required final pulumi.Input<String> displayName,

  /// Optional. Images exempted from this check. If any of the patterns match the image url, the check will not be evaluated.
  required final pulumi.Input<ImageAllowlistResponse> imageAllowlist,

  /// Optional. Require that an image is no older than a configured expiration time. Image age is determined by its upload time.
  required final pulumi.Input<ImageFreshnessCheckResponse> imageFreshnessCheck,

  /// Optional. Require a SimpleSigning-type attestation for every image in the deployment.
  required final pulumi.Input<SimpleSigningAttestationCheckResponse>
  simpleSigningAttestationCheck,

  /// Optional. Require that an image was built by a trusted builder (such as Google Cloud Build), meets requirements for Supply chain Levels for Software Artifacts (SLSA), and was built from a trusted source code repostitory.
  required final pulumi.Input<SlsaCheckResponse> slsaCheck,

  /// Optional. Require that an image lives in a trusted directory.
  required final pulumi.Input<TrustedDirectoryCheckResponse>
  trustedDirectoryCheck,

  /// Optional. Require that an image does not contain vulnerabilities that violate the configured rules, such as based on severity levels.
  required final pulumi.Input<VulnerabilityCheckResponse> vulnerabilityCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysDeny': alwaysDeny,
      'displayName': displayName,
      'imageAllowlist':
          pulumi.Input.mapInputValue<
            ImageAllowlistResponse,
            Map<String, dynamic>
          >(imageAllowlist, (value) => value.toMap()),
      'imageFreshnessCheck':
          pulumi.Input.mapInputValue<
            ImageFreshnessCheckResponse,
            Map<String, dynamic>
          >(imageFreshnessCheck, (value) => value.toMap()),
      'simpleSigningAttestationCheck':
          pulumi.Input.mapInputValue<
            SimpleSigningAttestationCheckResponse,
            Map<String, dynamic>
          >(simpleSigningAttestationCheck, (value) => value.toMap()),
      'slsaCheck':
          pulumi.Input.mapInputValue<SlsaCheckResponse, Map<String, dynamic>>(
            slsaCheck,
            (value) => value.toMap(),
          ),
      'trustedDirectoryCheck':
          pulumi.Input.mapInputValue<
            TrustedDirectoryCheckResponse,
            Map<String, dynamic>
          >(trustedDirectoryCheck, (value) => value.toMap()),
      'vulnerabilityCheck':
          pulumi.Input.mapInputValue<
            VulnerabilityCheckResponse,
            Map<String, dynamic>
          >(vulnerabilityCheck, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysDeny: pulumi.decodeInput(map['alwaysDeny'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      imageAllowlist: pulumi.decodeObjectInput(
        map['imageAllowlist'],
        ImageAllowlistResponse.fromMap,
      ),
      imageFreshnessCheck: pulumi.decodeObjectInput(
        map['imageFreshnessCheck'],
        ImageFreshnessCheckResponse.fromMap,
      ),
      simpleSigningAttestationCheck: pulumi.decodeObjectInput(
        map['simpleSigningAttestationCheck'],
        SimpleSigningAttestationCheckResponse.fromMap,
      ),
      slsaCheck: pulumi.decodeObjectInput(
        map['slsaCheck'],
        SlsaCheckResponse.fromMap,
      ),
      trustedDirectoryCheck: pulumi.decodeObjectInput(
        map['trustedDirectoryCheck'],
        TrustedDirectoryCheckResponse.fromMap,
      ),
      vulnerabilityCheck: pulumi.decodeObjectInput(
        map['vulnerabilityCheck'],
        VulnerabilityCheckResponse.fromMap,
      ),
    );
  }
}
