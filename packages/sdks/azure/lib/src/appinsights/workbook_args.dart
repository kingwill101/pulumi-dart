// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workbook_identity.dart';

/// {@template pulumi_appinsights_workbook_workbook_args_doc}
/// The set of arguments for Workbook.
/// {@endtemplate}
/// {@macro pulumi_appinsights_workbook_workbook_args_doc}
class const WorkbookArgs({
  /// Workbook category, as defined by the user at creation time. There may be additional category types beyond the following: `workbook`, `sentinel`. Defaults to `workbook`.
  final pulumi.Input<String?>? category,

  /// Configuration of this particular workbook. Configuration data is a string containing valid JSON.
  required final pulumi.Input<String> dataJson,

  /// Specifies the description of the workbook.
  final pulumi.Input<String?>? description,

  /// Specifies the user-defined name (display name) of the workbook.
  required final pulumi.Input<String> displayName,

  /// An `identity` block as defined below. Changing this forces a new Workbook to be created.
  final pulumi.Input<WorkbookIdentity?>? identity,

  /// Specifies the Azure Region where the Workbook should exist. Changing this forces a new Workbook to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Workbook as a UUID/GUID. It should not contain any uppercase letters. Changing this forces a new Workbook to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Workbook should exist. Changing this forces a new Workbook to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID for a source resource. It should not contain any uppercase letters. Defaults to `azure monitor`.
  final pulumi.Input<String?>? sourceId,

  /// Specifies the Resource Manager ID of the Storage Container when bring your own storage is used. Changing this forces a new Workbook to be created.
  ///
  /// &gt; **Note:** This is the Resource Manager ID of the Storage Container, rather than the regular ID - and can be accessed on the `azure.storage.Container` Data Source/Resource as `resourceManagerId`.
  final pulumi.Input<String?>? storageContainerId,

  /// A mapping of tags which should be assigned to the Workbook.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'dataJson': dataJson,
      'description': ?description,
      'displayName': displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            WorkbookIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sourceId': ?sourceId,
      'storageContainerId': ?storageContainerId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      dataJson: pulumi.decodeInput(map['dataJson'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        WorkbookIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeOptionalInput(
        map['sourceId'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeOptionalInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
