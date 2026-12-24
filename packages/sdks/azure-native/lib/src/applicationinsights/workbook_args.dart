// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workbook_resource_identity.dart';

/// {@template pulumi_applicationinsights_workbook_args_doc}
/// The set of arguments for Workbook.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_workbook_args_doc}
class const WorkbookArgs({
  /// Workbook category, as defined by the user at creation time.
  required final pulumi.Input<String> category,

  /// The description of the workbook.
  final pulumi.Input<String?>? description,

  /// The user-defined name (display name) of the workbook.
  required final pulumi.Input<String> displayName,

  /// Identity used for BYOS
  final pulumi.Input<WorkbookResourceIdentity?>? identity,

  /// The kind of workbook. Only valid value is shared.
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workbook resource. The value must be an UUID.
  final pulumi.Input<String?>? resourceName,

  /// Configuration of this particular workbook. Configuration data is a string containing valid JSON
  required final pulumi.Input<String> serializedData,

  /// ResourceId for a source resource.
  final pulumi.Input<String?>? sourceId,

  /// The resourceId to the storage account when bring your own storage is used
  final pulumi.Input<String?>? storageUri,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Workbook schema version format, like 'Notebook/1.0', which should match the workbook in serializedData
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'description': ?description,
      'displayName': displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkbookResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'serializedData': serializedData,
      'sourceId': ?sourceId,
      'storageUri': ?storageUri,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WorkbookResourceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
