// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_response.dart';

/// A single scope of the investigation
class const InvestigationScopeResponse({
  /// The ID of the scope of the investigation - either an Azure alert ID or an Azure resource ID
  required final pulumi.Input<String> id,

  /// The origin of the scope
  required final pulumi.Input<OriginResponse> origin,

  /// The relevance of the scope
  final pulumi.Input<String?>? relevance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'origin':
          pulumi.Input.mapInputValue<OriginResponse, Map<String, dynamic>>(
            origin,
            (value) => value.toMap(),
          ),
      'relevance': ?relevance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      origin: pulumi.decodeObjectInput(map['origin'], OriginResponse.fromMap),
      relevance: pulumi.decodeOptionalInput(
        map['relevance'],
        pulumi.decodeString,
      ),
    );
  }
}
