// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blueprint_get_published_blueprint_args_doc}
/// Arguments for getPublishedBlueprint.
/// {@endtemplate}
/// {@macro pulumi_blueprint_get_published_blueprint_args_doc}
class const GetPublishedBlueprintArgs({
  /// Name of the blueprint definition.
  required final pulumi.Input<String> blueprintName,

  /// The scope of the resource. Valid scopes are: management group (format: '/providers/Microsoft.Management/managementGroups/{managementGroup}'), subscription (format: '/subscriptions/{subscriptionId}').
  required final pulumi.Input<String> resourceScope,

  /// Version of the published blueprint definition.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprintName': blueprintName,
      'resourceScope': resourceScope,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprintName: pulumi.decodeInput(
        map['blueprintName'],
        pulumi.decodeString,
      ),
      resourceScope: pulumi.decodeInput(
        map['resourceScope'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
