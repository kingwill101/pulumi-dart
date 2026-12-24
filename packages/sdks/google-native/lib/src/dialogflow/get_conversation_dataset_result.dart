// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_conversation_info_response.dart';
import 'google_cloud_dialogflow_v2_input_config_response.dart';

/// Result data returned by getConversationDataset.
class const GetConversationDatasetResult({
  /// The number of conversations this conversation dataset contains.
  final String? conversationCount,

  /// Metadata set during conversation data import.
  final GoogleCloudDialogflowV2ConversationInfoResponse? conversationInfo,

  /// Creation time of this dataset.
  final String? createTime,

  /// Optional. The description of the dataset. Maximum of 10000 bytes.
  final String? description,

  /// The display name of the dataset. Maximum of 64 bytes.
  final String? displayName,

  /// Input configurations set during conversation data import.
  final GoogleCloudDialogflowV2InputConfigResponse? inputConfig,

  /// ConversationDataset resource name. Format: `projects//locations//conversationDatasets/`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationCount': ?conversationCount,
      'conversationInfo': ?conversationInfo?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'inputConfig': ?inputConfig?.toMap(),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationCount: pulumi.decodeOptional(
        map['conversationCount'],
        pulumi.decodeString,
      ),
      conversationInfo: pulumi.decodeNullableObject(
        map['conversationInfo'],
        GoogleCloudDialogflowV2ConversationInfoResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputConfig: pulumi.decodeNullableObject(
        map['inputConfig'],
        GoogleCloudDialogflowV2InputConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
