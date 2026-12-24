// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_access_control_action_response.dart';
import 'google_cloud_contentwarehouse_v1_add_to_folder_action_response.dart';
import 'google_cloud_contentwarehouse_v1_data_update_action_response.dart';
import 'google_cloud_contentwarehouse_v1_data_validation_action_response.dart';
import 'google_cloud_contentwarehouse_v1_delete_document_action_response.dart';
import 'google_cloud_contentwarehouse_v1_publish_action_response.dart';
import 'google_cloud_contentwarehouse_v1_remove_from_folder_action_response.dart';

/// Represents the action triggered by Rule Engine when the rule is true.
class const GoogleCloudContentwarehouseV1ActionResponse({
  /// Action triggering access control operations.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1AccessControlActionResponse
  >
  accessControl,

  /// ID of the action. Managed internally.
  required final pulumi.Input<String> actionId,

  /// Action triggering create document link operation.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1AddToFolderActionResponse
  >
  addToFolder,

  /// Action triggering data update operations.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1DataUpdateActionResponse
  >
  dataUpdate,

  /// Action triggering data validation operations.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1DataValidationActionResponse
  >
  dataValidation,

  /// Action deleting the document.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1DeleteDocumentActionResponse
  >
  deleteDocumentAction,

  /// Action publish to Pub/Sub operation.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1PublishActionResponse
  >
  publishToPubSub,

  /// Action removing a document from a folder.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1RemoveFromFolderActionResponse
  >
  removeFromFolderAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControl':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1AccessControlActionResponse,
            Map<String, dynamic>
          >(accessControl, (value) => value.toMap()),
      'actionId': actionId,
      'addToFolder':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1AddToFolderActionResponse,
            Map<String, dynamic>
          >(addToFolder, (value) => value.toMap()),
      'dataUpdate':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1DataUpdateActionResponse,
            Map<String, dynamic>
          >(dataUpdate, (value) => value.toMap()),
      'dataValidation':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1DataValidationActionResponse,
            Map<String, dynamic>
          >(dataValidation, (value) => value.toMap()),
      'deleteDocumentAction':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1DeleteDocumentActionResponse,
            Map<String, dynamic>
          >(deleteDocumentAction, (value) => value.toMap()),
      'publishToPubSub':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1PublishActionResponse,
            Map<String, dynamic>
          >(publishToPubSub, (value) => value.toMap()),
      'removeFromFolderAction':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1RemoveFromFolderActionResponse,
            Map<String, dynamic>
          >(removeFromFolderAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControl: pulumi.decodeObjectInput(
        map['accessControl'],
        GoogleCloudContentwarehouseV1AccessControlActionResponse.fromMap,
      ),
      actionId: pulumi.decodeInput(map['actionId'], pulumi.decodeString),
      addToFolder: pulumi.decodeObjectInput(
        map['addToFolder'],
        GoogleCloudContentwarehouseV1AddToFolderActionResponse.fromMap,
      ),
      dataUpdate: pulumi.decodeObjectInput(
        map['dataUpdate'],
        GoogleCloudContentwarehouseV1DataUpdateActionResponse.fromMap,
      ),
      dataValidation: pulumi.decodeObjectInput(
        map['dataValidation'],
        GoogleCloudContentwarehouseV1DataValidationActionResponse.fromMap,
      ),
      deleteDocumentAction: pulumi.decodeObjectInput(
        map['deleteDocumentAction'],
        GoogleCloudContentwarehouseV1DeleteDocumentActionResponse.fromMap,
      ),
      publishToPubSub: pulumi.decodeObjectInput(
        map['publishToPubSub'],
        GoogleCloudContentwarehouseV1PublishActionResponse.fromMap,
      ),
      removeFromFolderAction: pulumi.decodeObjectInput(
        map['removeFromFolderAction'],
        GoogleCloudContentwarehouseV1RemoveFromFolderActionResponse.fromMap,
      ),
    );
  }
}
