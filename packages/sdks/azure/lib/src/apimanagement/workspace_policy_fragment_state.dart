// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspacePolicyFragment resources.
class const WorkspacePolicyFragmentState({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementWorkspaceId,

  /// Specifies the description for the API Management Workspace Policy Fragment.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the API Management Workspace Policy Fragment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the XML content of the API Management Workspace Policy Fragment.
  final pulumi.Input<String?>? xmlContent,

  /// Specifies the XML format of the API Management Workspace Policy Fragment. Possible values are `xml` or `rawxml`. Defaults to `xml`.
  final pulumi.Input<String?>? xmlFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': ?apiManagementWorkspaceId,
      'description': ?description,
      'name': ?name,
      'xmlContent': ?xmlContent,
      'xmlFormat': ?xmlFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeOptionalInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      xmlContent: pulumi.decodeOptionalInput(
        map['xmlContent'],
        pulumi.decodeString,
      ),
      xmlFormat: pulumi.decodeOptionalInput(
        map['xmlFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
