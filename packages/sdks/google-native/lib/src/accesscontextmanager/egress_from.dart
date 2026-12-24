// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'egress_from_identity_type.dart';
import 'egress_from_source_restriction.dart';
import 'egress_source.dart';

/// Defines the conditions under which an EgressPolicy matches a request. Conditions based on information about the source of the request. Note that if the destination of the request is also protected by a ServicePerimeter, then that ServicePerimeter must have an IngressPolicy which allows access in order for this request to succeed.
class const EgressFrom({
  /// A list of identities that are allowed access through this [EgressPolicy]. Should be in the format of email address. The email address should represent individual user or service account only.
  final pulumi.Input<List<String>?>? identities,

  /// Specifies the type of identities that are allowed access to outside the perimeter. If left unspecified, then members of `identities` field will be allowed access.
  final pulumi.Input<EgressFromIdentityType?>? identityType,

  /// Whether to enforce traffic restrictions based on `sources` field. If the `sources` fields is non-empty, then this field must be set to `SOURCE_RESTRICTION_ENABLED`.
  final pulumi.Input<EgressFromSourceRestriction?>? sourceRestriction,

  /// Sources that this EgressPolicy authorizes access from. If this field is not empty, then `source_restriction` must be set to `SOURCE_RESTRICTION_ENABLED`.
  final pulumi.Input<List<EgressSource>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities': ?identities,
      'identityType':
          ?pulumi.Input.mapOptionalInputValue<EgressFromIdentityType, String>(
            identityType,
            (value) => value.wireValue,
          ),
      'sourceRestriction':
          ?pulumi.Input.mapOptionalInputValue<
            EgressFromSourceRestriction,
            String
          >(sourceRestriction, (value) => value.wireValue),
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<EgressSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<EgressSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeOptionalInput(
        map['identities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identityType: pulumi.decodeEnumOptionalInput(
        map['identityType'],
        EgressFromIdentityType.fromValue,
      ),
      sourceRestriction: pulumi.decodeEnumOptionalInput(
        map['sourceRestriction'],
        EgressFromSourceRestriction.fromValue,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, EgressSource.fromMap),
      ),
    );
  }
}
