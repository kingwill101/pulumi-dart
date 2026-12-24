// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canonical_profile_definition_response_properties.dart';

/// Definition of canonical profile.
class const CanonicalProfileDefinitionResponse({
  /// Canonical profile ID.
  final pulumi.Input<int?>? canonicalProfileId,

  /// Properties of the canonical profile.
  final pulumi.Input<List<CanonicalProfileDefinitionResponseProperties>?>?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalProfileId': ?canonicalProfileId,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<CanonicalProfileDefinitionResponseProperties>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  CanonicalProfileDefinitionResponseProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalProfileId: pulumi.decodeOptionalInput(
        map['canonicalProfileId'],
        pulumi.decodeInt,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          CanonicalProfileDefinitionResponseProperties.fromMap,
        ),
      ),
    );
  }
}
