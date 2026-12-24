// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_perimeters_service_perimeter_status_egress_policy_egress_from_source.dart';

class const ServicePerimetersServicePerimeterStatusEgressPolicyEgressFrom({
  /// Identities can be an individual user, service account, Google group,
  /// or third-party identity. For third-party identity, only single identities
  /// are supported and other identity types are not supported.The v1 identities
  /// that have the prefix user, group and serviceAccount in
  /// https://cloud.google.com/iam/docs/principal-identifiers#v1 are supported.
  final pulumi.Input<List<String>?>? identities,

  /// Specifies the type of identities that are allowed access to outside the
  /// perimeter. If left unspecified, then members of `identities` field will
  /// be allowed access.
  /// Possible values are: `IDENTITY_TYPE_UNSPECIFIED`, `ANY_IDENTITY`, `ANY_USER_ACCOUNT`, `ANY_SERVICE_ACCOUNT`.
  final pulumi.Input<String?>? identityType,

  /// Whether to enforce traffic restrictions based on `sources` field. If the `sources` field is non-empty, then this field must be set to `SOURCE_RESTRICTION_ENABLED`.
  /// Possible values are: `SOURCE_RESTRICTION_UNSPECIFIED`, `SOURCE_RESTRICTION_ENABLED`, `SOURCE_RESTRICTION_DISABLED`.
  final pulumi.Input<String?>? sourceRestriction,

  /// Sources that this EgressPolicy authorizes access from.
  /// Structure is documented below.
  final pulumi.Input<
    List<ServicePerimetersServicePerimeterStatusEgressPolicyEgressFromSource>?
  >?
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities': ?identities,
      'identityType': ?identityType,
      'sourceRestriction': ?sourceRestriction,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServicePerimetersServicePerimeterStatusEgressPolicyEgressFromSource
            >,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  ServicePerimetersServicePerimeterStatusEgressPolicyEgressFromSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeOptionalInput(
        map['identities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      sourceRestriction: pulumi.decodeOptionalInput(
        map['sourceRestriction'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          ServicePerimetersServicePerimeterStatusEgressPolicyEgressFromSource
              .fromMap,
        ),
      ),
    );
  }
}
