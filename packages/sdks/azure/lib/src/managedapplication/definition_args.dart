// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'definition_authorization.dart';

/// {@template pulumi_managedapplication_definition_definition_args_doc}
/// The set of arguments for Definition.
/// {@endtemplate}
/// {@macro pulumi_managedapplication_definition_definition_args_doc}
class const DefinitionArgs({
  /// One or more `authorization` block defined below.
  final pulumi.Input<List<DefinitionAuthorization>?>? authorizations,

  /// Specifies the `createUiDefinition` JSON for the backing template with `Microsoft.Solutions/applications` resource.
  final pulumi.Input<String?>? createUiDefinition,

  /// Specifies the managed application definition description.
  final pulumi.Input<String?>? description,

  /// Specifies the managed application definition display name.
  required final pulumi.Input<String> displayName,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the managed application lock level. Valid values include `CanNotDelete`, `None`, `ReadOnly`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> lockLevel,

  /// Specifies the inline main template JSON which has resources to be provisioned.
  final pulumi.Input<String?>? mainTemplate,

  /// Specifies the name of the Managed Application Definition. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Is the package enabled? Defaults to `true`.
  final pulumi.Input<bool?>? packageEnabled,

  /// Specifies the managed application definition package file Uri.
  final pulumi.Input<String?>? packageFileUri,

  /// The name of the Resource Group where the Managed Application Definition should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  ///
  /// &gt; **Note:** If either `createUiDefinition` or `mainTemplate` is set they both must be set.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefinitionAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  DefinitionAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createUiDefinition': ?createUiDefinition,
      'description': ?description,
      'displayName': displayName,
      'location': ?location,
      'lockLevel': lockLevel,
      'mainTemplate': ?mainTemplate,
      'name': ?name,
      'packageEnabled': ?packageEnabled,
      'packageFileUri': ?packageFileUri,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) =>
            pulumi.decodeObjectList(value, DefinitionAuthorization.fromMap),
      ),
      createUiDefinition: pulumi.decodeOptionalInput(
        map['createUiDefinition'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockLevel: pulumi.decodeInput(map['lockLevel'], pulumi.decodeString),
      mainTemplate: pulumi.decodeOptionalInput(
        map['mainTemplate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageEnabled: pulumi.decodeOptionalInput(
        map['packageEnabled'],
        pulumi.decodeBool,
      ),
      packageFileUri: pulumi.decodeOptionalInput(
        map['packageFileUri'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
