// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'my_workbook_managed_identity.dart';

/// {@template pulumi_applicationinsights_my_workbook_args_doc}
/// The set of arguments for MyWorkbook.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_my_workbook_args_doc}
class const MyWorkbookArgs({
  /// Workbook category, as defined by the user at creation time.
  required final pulumi.Input<String> category,

  /// The user-defined name of the private workbook.
  required final pulumi.Input<String> displayName,

  /// Azure resource Id
  final pulumi.Input<String?>? id,

  /// Identity used for BYOS
  final pulumi.Input<MyWorkbookManagedIdentity?>? identity,

  /// The kind of workbook. Choices are user and shared.
  final pulumi.Input<dynamic>? kind,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// Azure resource name
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  final pulumi.Input<String?>? resourceName,

  /// Configuration of this particular private workbook. Configuration data is a string containing valid JSON
  required final pulumi.Input<String> serializedData,

  /// Optional resourceId for a source resource.
  final pulumi.Input<String?>? sourceId,

  /// BYOS Storage Account URI
  final pulumi.Input<String?>? storageUri,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Azure resource type
  final pulumi.Input<String?>? type,

  /// This instance's version of the data model. This can change as new features are added that can be marked private workbook.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'displayName': displayName,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MyWorkbookManagedIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'serializedData': serializedData,
      'sourceId': ?sourceId,
      'storageUri': ?storageUri,
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MyWorkbookManagedIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      serializedData: pulumi.decodeInput(
        map['serializedData'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
      storageUri: pulumi.decodeOptionalInput(
        map['storageUri'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
