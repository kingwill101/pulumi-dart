// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_attempt_info_response.dart';
import 'provisioning_issue_response.dart';

/// Configuration and state of a Managed Certificate. Certificate Manager provisions and renews Managed Certificates automatically, for as long as it's authorized to do so.
class const ManagedCertificateResponse({
  /// Detailed state of the latest authorization attempt for each domain specified for managed certificate resource.
  required final pulumi.Input<List<AuthorizationAttemptInfoResponse>>
  authorizationAttemptInfo,

  /// Immutable. Authorizations that will be used for performing domain authorization.
  required final pulumi.Input<List<String>> dnsAuthorizations,

  /// Immutable. The domains for which a managed SSL certificate will be generated. Wildcard domains are only supported with DNS challenge resolution.
  required final pulumi.Input<List<String>> domains,

  /// Immutable. The resource name for a CertificateIssuanceConfig used to configure private PKI certificates in the format `projects/*/locations/*/certificateIssuanceConfigs/*`. If this field is not set, the certificates will instead be publicly signed as documented at https://cloud.google.com/load-balancing/docs/ssl-certificates/google-managed-certs#caa.
  required final pulumi.Input<String> issuanceConfig,

  /// Information about issues with provisioning a Managed Certificate.
  required final pulumi.Input<ProvisioningIssueResponse> provisioningIssue,

  /// State of the managed certificate resource.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationAttemptInfo':
          pulumi.Input.mapInputValue<
            List<AuthorizationAttemptInfoResponse>,
            List<Map<String, dynamic>>
          >(
            authorizationAttemptInfo,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizationAttemptInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsAuthorizations': dnsAuthorizations,
      'domains': domains,
      'issuanceConfig': issuanceConfig,
      'provisioningIssue':
          pulumi.Input.mapInputValue<
            ProvisioningIssueResponse,
            Map<String, dynamic>
          >(provisioningIssue, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationAttemptInfo: pulumi.decodeInput(
        map['authorizationAttemptInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorizationAttemptInfoResponse.fromMap,
        ),
      ),
      dnsAuthorizations: pulumi.decodeInput(
        map['dnsAuthorizations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issuanceConfig: pulumi.decodeInput(
        map['issuanceConfig'],
        pulumi.decodeString,
      ),
      provisioningIssue: pulumi.decodeObjectInput(
        map['provisioningIssue'],
        ProvisioningIssueResponse.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
