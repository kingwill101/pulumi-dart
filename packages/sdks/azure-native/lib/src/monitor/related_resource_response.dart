// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_response.dart';

/// Properties of a resource which is related to the issue
class const RelatedResourceResponse({
  /// The time this relation was added to the issue (in UTC)
  required final pulumi.Input<String> addedAt,

  /// The resource ID
  required final pulumi.Input<String> id,

  /// The last update time of this relation (in UTC)
  required final pulumi.Input<String> lastModifiedAt,

  /// The source that related the resource to the issue
  required final pulumi.Input<OriginResponse> origin,

  /// The resource's relevance status
  required final pulumi.Input<String> relevance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedAt': addedAt,
      'id': id,
      'lastModifiedAt': lastModifiedAt,
      'origin':
          pulumi.Input.mapInputValue<OriginResponse, Map<String, dynamic>>(
            origin,
            (value) => value.toMap(),
          ),
      'relevance': relevance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedAt: pulumi.decodeInput(map['addedAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastModifiedAt: pulumi.decodeInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeObjectInput(map['origin'], OriginResponse.fromMap),
      relevance: pulumi.decodeInput(map['relevance'], pulumi.decodeString),
    );
  }
}
