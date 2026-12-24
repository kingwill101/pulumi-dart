// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_pool_issuance_policy_allowed_issuance_modes.dart';
import 'ca_pool_issuance_policy_allowed_key_type.dart';
import 'ca_pool_issuance_policy_baseline_values.dart';
import 'ca_pool_issuance_policy_identity_constraints.dart';
import 'ca_pool_issuance_policy_passthrough_extensions.dart';

class const CaPoolIssuancePolicy({
  /// If set to true, allows requesters to specify the requestedNotBeforeTime
  /// field when creating a Certificate. Certificates requested with this
  /// option enabled will have a 'not_before_time' equal to the value
  /// specified in the request.
  final pulumi.Input<bool?>? allowRequesterSpecifiedNotBeforeTime,

  /// IssuanceModes specifies the allowed ways in which Certificates may be requested from this CaPool.
  /// Structure is documented below.
  final pulumi.Input<CaPoolIssuancePolicyAllowedIssuanceModes?>?
  allowedIssuanceModes,

  /// If any AllowedKeyType is specified, then the certificate request's public key must match one of the key types listed here.
  /// Otherwise, any key may be used. You can specify only one key type of those listed here.
  /// Structure is documented below.
  final pulumi.Input<List<CaPoolIssuancePolicyAllowedKeyType>?>?
  allowedKeyTypes,

  /// The duration to backdate all certificates issued from this CaPool. If not set, the
  /// certificates will be issued with a notBeforeTime of the issuance time (i.e. the current
  /// time). If set, the certificates will be issued with a notBeforeTime of the issuance
  /// time minus the backdate_duration. The notAfterTime will be adjusted to preserve the
  /// requested lifetime. The backdateDuration must be less than or equal to 48 hours.
  final pulumi.Input<String?>? backdateDuration,

  /// A set of X.509 values that will be applied to all certificates issued through this CaPool. If a certificate request
  /// includes conflicting values for the same properties, they will be overwritten by the values defined here. If a certificate
  /// request uses a CertificateTemplate that defines conflicting predefinedValues for the same properties, the certificate
  /// issuance request will fail.
  /// Structure is documented below.
  final pulumi.Input<CaPoolIssuancePolicyBaselineValues?>? baselineValues,

  /// Describes constraints on identities that may appear in Certificates issued through this CaPool.
  /// If this is omitted, then this CaPool will not add restrictions on a certificate's identity.
  /// Structure is documented below.
  final pulumi.Input<CaPoolIssuancePolicyIdentityConstraints?>?
  identityConstraints,

  /// The maximum lifetime allowed for issued Certificates. Note that if the issuing CertificateAuthority
  /// expires before a Certificate's requested maximumLifetime, the effective lifetime will be explicitly truncated to match it.
  final pulumi.Input<String?>? maximumLifetime,

  /// Describes the set of X.509 extensions that may appear in a Certificate issued through this CaPool.
  /// If a certificate request sets extensions that don't appear in the passthrough_extensions, those extensions
  /// will be dropped. If a certificate request uses a CertificateTemplate with predefinedValues that don't
  /// appear here, the certificate issuance request will fail. If this is omitted, then this CaPool will not
  /// add restrictions on a certificate's X.509 extensions. These constraints do not apply to X.509 extensions
  /// set in this CaPool's baseline_values.
  /// Structure is documented below.
  final pulumi.Input<CaPoolIssuancePolicyPassthroughExtensions?>?
  passthroughExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowRequesterSpecifiedNotBeforeTime':
          ?allowRequesterSpecifiedNotBeforeTime,
      'allowedIssuanceModes':
          ?pulumi.Input.mapOptionalInputValue<
            CaPoolIssuancePolicyAllowedIssuanceModes,
            Map<String, dynamic>
          >(allowedIssuanceModes, (value) => value.toMap()),
      'allowedKeyTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<CaPoolIssuancePolicyAllowedKeyType>,
            List<Map<String, dynamic>>
          >(
            allowedKeyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  CaPoolIssuancePolicyAllowedKeyType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'backdateDuration': ?backdateDuration,
      'baselineValues':
          ?pulumi.Input.mapOptionalInputValue<
            CaPoolIssuancePolicyBaselineValues,
            Map<String, dynamic>
          >(baselineValues, (value) => value.toMap()),
      'identityConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            CaPoolIssuancePolicyIdentityConstraints,
            Map<String, dynamic>
          >(identityConstraints, (value) => value.toMap()),
      'maximumLifetime': ?maximumLifetime,
      'passthroughExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            CaPoolIssuancePolicyPassthroughExtensions,
            Map<String, dynamic>
          >(passthroughExtensions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowRequesterSpecifiedNotBeforeTime: pulumi.decodeOptionalInput(
        map['allowRequesterSpecifiedNotBeforeTime'],
        pulumi.decodeBool,
      ),
      allowedIssuanceModes: pulumi.decodeOptionalObjectInput(
        map['allowedIssuanceModes'],
        CaPoolIssuancePolicyAllowedIssuanceModes.fromMap,
      ),
      allowedKeyTypes: pulumi.decodeOptionalInput(
        map['allowedKeyTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          CaPoolIssuancePolicyAllowedKeyType.fromMap,
        ),
      ),
      backdateDuration: pulumi.decodeOptionalInput(
        map['backdateDuration'],
        pulumi.decodeString,
      ),
      baselineValues: pulumi.decodeOptionalObjectInput(
        map['baselineValues'],
        CaPoolIssuancePolicyBaselineValues.fromMap,
      ),
      identityConstraints: pulumi.decodeOptionalObjectInput(
        map['identityConstraints'],
        CaPoolIssuancePolicyIdentityConstraints.fromMap,
      ),
      maximumLifetime: pulumi.decodeOptionalInput(
        map['maximumLifetime'],
        pulumi.decodeString,
      ),
      passthroughExtensions: pulumi.decodeOptionalObjectInput(
        map['passthroughExtensions'],
        CaPoolIssuancePolicyPassthroughExtensions.fromMap,
      ),
    );
  }
}
