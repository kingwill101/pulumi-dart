// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_access_control_action.dart';
import 'google_cloud_contentwarehouse_v1_add_to_folder_action.dart';
import 'google_cloud_contentwarehouse_v1_data_update_action.dart';
import 'google_cloud_contentwarehouse_v1_data_validation_action.dart';
import 'google_cloud_contentwarehouse_v1_delete_document_action.dart';
import 'google_cloud_contentwarehouse_v1_publish_action.dart';
import 'google_cloud_contentwarehouse_v1_remove_from_folder_action.dart';

/// Represents the action triggered by Rule Engine when the rule is true.
class const GoogleCloudContentwarehouseV1Action({
  /// Action triggering access control operations.
  final pulumi.Input<GoogleCloudContentwarehouseV1AccessControlAction?>?
  accessControl,

  /// ID of the action. Managed internally.
  final pulumi.Input<String?>? actionId,

  /// Action triggering create document link operation.
  final pulumi.Input<GoogleCloudContentwarehouseV1AddToFolderAction?>?
  addToFolder,

  /// Action triggering data update operations.
  final pulumi.Input<GoogleCloudContentwarehouseV1DataUpdateAction?>?
  dataUpdate,

  /// Action triggering data validation operations.
  final pulumi.Input<GoogleCloudContentwarehouseV1DataValidationAction?>?
  dataValidation,

  /// Action deleting the document.
  final pulumi.Input<GoogleCloudContentwarehouseV1DeleteDocumentAction?>?
  deleteDocumentAction,

  /// Action publish to Pub/Sub operation.
  final pulumi.Input<GoogleCloudContentwarehouseV1PublishAction?>?
  publishToPubSub,

  /// Action removing a document from a folder.
  final pulumi.Input<GoogleCloudContentwarehouseV1RemoveFromFolderAction?>?
  removeFromFolderAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControl':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1AccessControlAction,
            Map<String, dynamic>
          >(accessControl, (value) => value.toMap()),
      'actionId': ?actionId,
      'addToFolder':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1AddToFolderAction,
            Map<String, dynamic>
          >(addToFolder, (value) => value.toMap()),
      'dataUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1DataUpdateAction,
            Map<String, dynamic>
          >(dataUpdate, (value) => value.toMap()),
      'dataValidation':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1DataValidationAction,
            Map<String, dynamic>
          >(dataValidation, (value) => value.toMap()),
      'deleteDocumentAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1DeleteDocumentAction,
            Map<String, dynamic>
          >(deleteDocumentAction, (value) => value.toMap()),
      'publishToPubSub':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1PublishAction,
            Map<String, dynamic>
          >(publishToPubSub, (value) => value.toMap()),
      'removeFromFolderAction':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1RemoveFromFolderAction,
            Map<String, dynamic>
          >(removeFromFolderAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControl: pulumi.decodeOptionalObjectInput(
        map['accessControl'],
        GoogleCloudContentwarehouseV1AccessControlAction.fromMap,
      ),
      actionId: pulumi.decodeOptionalInput(
        map['actionId'],
        pulumi.decodeString,
      ),
      addToFolder: pulumi.decodeOptionalObjectInput(
        map['addToFolder'],
        GoogleCloudContentwarehouseV1AddToFolderAction.fromMap,
      ),
      dataUpdate: pulumi.decodeOptionalObjectInput(
        map['dataUpdate'],
        GoogleCloudContentwarehouseV1DataUpdateAction.fromMap,
      ),
      dataValidation: pulumi.decodeOptionalObjectInput(
        map['dataValidation'],
        GoogleCloudContentwarehouseV1DataValidationAction.fromMap,
      ),
      deleteDocumentAction: pulumi.decodeOptionalObjectInput(
        map['deleteDocumentAction'],
        GoogleCloudContentwarehouseV1DeleteDocumentAction.fromMap,
      ),
      publishToPubSub: pulumi.decodeOptionalObjectInput(
        map['publishToPubSub'],
        GoogleCloudContentwarehouseV1PublishAction.fromMap,
      ),
      removeFromFolderAction: pulumi.decodeOptionalObjectInput(
        map['removeFromFolderAction'],
        GoogleCloudContentwarehouseV1RemoveFromFolderAction.fromMap,
      ),
    );
  }
}
