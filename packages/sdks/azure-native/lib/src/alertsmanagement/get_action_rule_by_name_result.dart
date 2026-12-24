import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_group_response.dart';
import 'diagnostics_response.dart';
import 'suppression_response.dart';

/// Result data returned by getActionRuleByName.
class const GetActionRuleByNameResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Azure resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Azure resource name
  final String? name,

  /// action rule properties
  final dynamic properties,

  /// Resource tags
  final Map<String, String>? tags,

  /// Azure resource type
  final String? type,
}) {
  /// Typed view of [properties].
  GetActionRuleByNameResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetActionRuleByNameResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetActionRuleByNameResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetActionRuleByNameResultPropertiesUnion item => item,
    ActionGroupResponse item =>
      GetActionRuleByNameResultPropertiesUnionAsActionGroupResponse(item),
    DiagnosticsResponse item =>
      GetActionRuleByNameResultPropertiesUnionAsDiagnosticsResponse(item),
    SuppressionResponse item =>
      GetActionRuleByNameResultPropertiesUnionAsSuppressionResponse(item),
    Map map => pulumi.decodeObject(
      map,
      GetActionRuleByNameResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetActionRuleByNameResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ActionGroup' =>
      GetActionRuleByNameResultPropertiesUnionAsActionGroupResponse(
        ActionGroupResponse.fromMap(map),
      ),
    'Diagnostics' =>
      GetActionRuleByNameResultPropertiesUnionAsDiagnosticsResponse(
        DiagnosticsResponse.fromMap(map),
      ),
    'Suppression' =>
      GetActionRuleByNameResultPropertiesUnionAsSuppressionResponse(
        SuppressionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetActionRuleByNameResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetActionRuleByNameResultPropertiesUnionAsActionGroupResponse(
  final ActionGroupResponse value,
) extends GetActionRuleByNameResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'ActionGroup', ...value.toMap()};
}

final class const GetActionRuleByNameResultPropertiesUnionAsDiagnosticsResponse(
  final DiagnosticsResponse value,
) extends GetActionRuleByNameResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Diagnostics', ...value.toMap()};
}

final class const GetActionRuleByNameResultPropertiesUnionAsSuppressionResponse(
  final SuppressionResponse value,
) extends GetActionRuleByNameResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Suppression', ...value.toMap()};
}
