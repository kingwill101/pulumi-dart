// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'egress_source_response.dart';

/// Defines the conditions under which an EgressPolicy matches a request. Conditions based on information about the source of the request. Note that if the destination of the request is also protected by a ServicePerimeter, then that ServicePerimeter must have an IngressPolicy which allows access in order for this request to succeed.
class const EgressFromResponse({
  /// A list of identities that are allowed access through this [EgressPolicy]. Should be in the format of email address. The email address should represent individual user or service account only.
  required final pulumi.Input<List<String>> identities,

  /// Specifies the type of identities that are allowed access to outside the perimeter. If left unspecified, then members of `identities` field will be allowed access.
  required final pulumi.Input<String> identityType,

  /// Whether to enforce traffic restrictions based on `sources` field. If the `sources` fields is non-empty, then this field must be set to `SOURCE_RESTRICTION_ENABLED`.
  required final pulumi.Input<String> sourceRestriction,

  /// Sources that this EgressPolicy authorizes access from. If this field is not empty, then `source_restriction` must be set to `SOURCE_RESTRICTION_ENABLED`.
  required final pulumi.Input<List<EgressSourceResponse>> sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities': identities,
      'identityType': identityType,
      'sourceRestriction': sourceRestriction,
      'sources':
          pulumi.Input.mapInputValue<
            List<EgressSourceResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  EgressSourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identities: pulumi.decodeInput(
        map['identities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identityType: pulumi.decodeInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      sourceRestriction: pulumi.decodeInput(
        map['sourceRestriction'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, EgressSourceResponse.fromMap),
      ),
    );
  }
}
