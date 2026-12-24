// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_source_response.dart';

/// Defines the conditions under which an IngressPolicy matches a request. Conditions are based on information about the source of the request. The request must satisfy what is defined in `sources` AND identity related fields in order to match.
class const IngressFromResponse({
  /// A list of identities that are allowed access through this ingress policy. Should be in the format of email address. The email address should represent individual user or service account only.
  required final pulumi.Input<List<String>> identities,

  /// Specifies the type of identities that are allowed access from outside the perimeter. If left unspecified, then members of `identities` field will be allowed access.
  required final pulumi.Input<String> identityType,

  /// Sources that this IngressPolicy authorizes access from.
  required final pulumi.Input<List<IngressSourceResponse>> sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identities': identities,
      'identityType': identityType,
      'sources':
          pulumi.Input.mapInputValue<
            List<IngressSourceResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  IngressSourceResponse,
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
      sources: pulumi.decodeInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, IngressSourceResponse.fromMap),
      ),
    );
  }
}
