// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'business_process_identifier.dart';
import 'business_process_mapping_item.dart';
import 'business_process_stage.dart';

/// {@template pulumi_integrationspaces_business_process_args_doc}
/// The set of arguments for BusinessProcess.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_business_process_args_doc}
class const BusinessProcessArgs({
  /// The name of the Application
  required final pulumi.Input<String> applicationName,

  /// The business process mapping.
  final pulumi.Input<Map<String, BusinessProcessMappingItem>?>?
  businessProcessMapping,

  /// The name of the business process
  final pulumi.Input<String?>? businessProcessName,

  /// The business process stages.
  final pulumi.Input<Map<String, BusinessProcessStage>?>? businessProcessStages,

  /// The description of the business process.
  final pulumi.Input<String?>? description,

  /// The business process identifier.
  final pulumi.Input<BusinessProcessIdentifier?>? identifier,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the space
  required final pulumi.Input<String> spaceName,

  /// The table name of the business process.
  final pulumi.Input<String?>? tableName,

  /// The tracking data store reference name.
  final pulumi.Input<String?>? trackingDataStoreReferenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'businessProcessMapping':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, BusinessProcessMappingItem>,
            Map<String, Map<String, dynamic>>
          >(
            businessProcessMapping,
            (value) =>
                pulumi.Input.encodeMapValues<
                  BusinessProcessMappingItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'businessProcessName': ?businessProcessName,
      'businessProcessStages':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, BusinessProcessStage>,
            Map<String, Map<String, dynamic>>
          >(
            businessProcessStages,
            (value) =>
                pulumi.Input.encodeMapValues<
                  BusinessProcessStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'identifier':
          ?pulumi.Input.mapOptionalInputValue<
            BusinessProcessIdentifier,
            Map<String, dynamic>
          >(identifier, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'spaceName': spaceName,
      'tableName': ?tableName,
      'trackingDataStoreReferenceName': ?trackingDataStoreReferenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      businessProcessMapping: pulumi.decodeOptionalInput(
        map['businessProcessMapping'],
        (value) =>
            pulumi.decodeObjectMap(value, BusinessProcessMappingItem.fromMap),
      ),
      businessProcessName: pulumi.decodeOptionalInput(
        map['businessProcessName'],
        pulumi.decodeString,
      ),
      businessProcessStages: pulumi.decodeOptionalInput(
        map['businessProcessStages'],
        (value) => pulumi.decodeObjectMap(value, BusinessProcessStage.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalObjectInput(
        map['identifier'],
        BusinessProcessIdentifier.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      trackingDataStoreReferenceName: pulumi.decodeOptionalInput(
        map['trackingDataStoreReferenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
