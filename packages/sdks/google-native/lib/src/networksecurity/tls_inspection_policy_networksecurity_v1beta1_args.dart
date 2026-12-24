// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_policy_min_tls_version_networksecurity_v1beta1.dart';
import 'tls_inspection_policy_tls_feature_profile_networksecurity_v1beta1.dart';

/// {@template pulumi_networksecurity_v1beta1_tls_inspection_policy_networksecurity_v1beta1_args_doc}
/// The set of arguments for TlsInspectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_tls_inspection_policy_networksecurity_v1beta1_args_doc}
class const TlsInspectionPolicyNetworksecurityV1beta1Args({
  /// A CA pool resource used to issue interception certificates. The CA pool string has a relative resource path following the form "projects/{project}/locations/{location}/caPools/{ca_pool}".
  required final pulumi.Input<String> caPool,

  /// Optional. List of custom TLS cipher suites selected. This field is valid only if the selected tls_feature_profile is CUSTOM. The compute.SslPoliciesService.ListAvailableFeatures method returns the set of features that can be specified in this list. Note that Secure Web Proxy does not yet honor this field.
  final pulumi.Input<List<String>?>? customTlsFeatures,

  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. If FALSE (the default), use our default set of public CAs in addition to any CAs specified in trust_config. These public CAs are currently based on the Mozilla Root Program and are subject to change over time. If TRUE, do not accept our default set of public CAs. Only CAs specified in trust_config will be accepted. This defaults to FALSE (use public CAs in addition to trust_config) for backwards compatibility, but trusting public root CAs is *not recommended* unless the traffic in question is outbound to public web servers. When possible, prefer setting this to "false" and explicitly specifying trusted CAs and certificates in a TrustConfig. Note that Secure Web Proxy does not yet honor this field.
  final pulumi.Input<bool?>? excludePublicCaSet,
  final pulumi.Input<String?>? location,

  /// Optional. Minimum TLS version that the firewall should use when negotiating connections with both clients and servers. If this is not set, then the default value is to allow the broadest set of clients and servers (TLS 1.0 or higher). Setting this to more restrictive values may improve security, but may also prevent the firewall from connecting to some clients or servers. Note that Secure Web Proxy does not yet honor this field.
  final pulumi.Input<TlsInspectionPolicyMinTlsVersionNetworksecurityV1beta1?>?
  minTlsVersion,

  /// Name of the resource. Name is of the form projects/{project}/locations/{location}/tlsInspectionPolicies/{tls_inspection_policy} tls_inspection_policy should match the pattern:(^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$).
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. The selected Profile. If this is not set, then the default value is to allow the broadest set of clients and servers ("PROFILE_COMPATIBLE"). Setting this to more restrictive values may improve security, but may also prevent the TLS inspection proxy from connecting to some clients or servers. Note that Secure Web Proxy does not yet honor this field.
  final pulumi.Input<
    TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1?
  >?
  tlsFeatureProfile,

  /// Required. Short name of the TlsInspectionPolicy resource to be created. This value should be 1-63 characters long, containing only letters, numbers, hyphens, and underscores, and should not start with a number. E.g. "tls_inspection_policy1".
  required final pulumi.Input<String> tlsInspectionPolicyId,

  /// Optional. A TrustConfig resource used when making a connection to the TLS server. This is a relative resource path following the form "projects/{project}/locations/{location}/trustConfigs/{trust_config}". This is necessary to intercept TLS connections to servers with certificates signed by a private CA or self-signed certificates. Note that Secure Web Proxy does not yet honor this field.
  final pulumi.Input<String?>? trustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caPool': caPool,
      'customTlsFeatures': ?customTlsFeatures,
      'description': ?description,
      'excludePublicCaSet': ?excludePublicCaSet,
      'location': ?location,
      'minTlsVersion':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionPolicyMinTlsVersionNetworksecurityV1beta1,
            String
          >(minTlsVersion, (value) => value.wireValue),
      'name': ?name,
      'project': ?project,
      'tlsFeatureProfile':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1,
            String
          >(tlsFeatureProfile, (value) => value.wireValue),
      'tlsInspectionPolicyId': tlsInspectionPolicyId,
      'trustConfig': ?trustConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caPool: pulumi.decodeInput(map['caPool'], pulumi.decodeString),
      customTlsFeatures: pulumi.decodeOptionalInput(
        map['customTlsFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludePublicCaSet: pulumi.decodeOptionalInput(
        map['excludePublicCaSet'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minTlsVersion: pulumi.decodeEnumOptionalInput(
        map['minTlsVersion'],
        TlsInspectionPolicyMinTlsVersionNetworksecurityV1beta1.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tlsFeatureProfile: pulumi.decodeEnumOptionalInput(
        map['tlsFeatureProfile'],
        TlsInspectionPolicyTlsFeatureProfileNetworksecurityV1beta1.fromValue,
      ),
      tlsInspectionPolicyId: pulumi.decodeInput(
        map['tlsInspectionPolicyId'],
        pulumi.decodeString,
      ),
      trustConfig: pulumi.decodeOptionalInput(
        map['trustConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
