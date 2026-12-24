// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_notebook_keys_result_response.dart';
import 'registry_list_credentials_result_response.dart';

/// Result data returned by listWorkspaceKeys.
class const ListWorkspaceKeysResult({
  /// The access key of the workspace app insights
  final String? appInsightsInstrumentationKey,
  final RegistryListCredentialsResultResponse? containerRegistryCredentials,
  final ListNotebookKeysResultResponse? notebookAccessKeys,

  /// The arm Id key of the workspace storage
  final String? userStorageArmId,

  /// The access key of the workspace storage
  final String? userStorageKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsInstrumentationKey': ?appInsightsInstrumentationKey,
      'containerRegistryCredentials': ?containerRegistryCredentials?.toMap(),
      'notebookAccessKeys': ?notebookAccessKeys?.toMap(),
      'userStorageArmId': ?userStorageArmId,
      'userStorageKey': ?userStorageKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsInstrumentationKey: pulumi.decodeOptional(
        map['appInsightsInstrumentationKey'],
        pulumi.decodeString,
      ),
      containerRegistryCredentials: pulumi.decodeNullableObject(
        map['containerRegistryCredentials'],
        RegistryListCredentialsResultResponse.fromMap,
      ),
      notebookAccessKeys: pulumi.decodeNullableObject(
        map['notebookAccessKeys'],
        ListNotebookKeysResultResponse.fromMap,
      ),
      userStorageArmId: pulumi.decodeOptional(
        map['userStorageArmId'],
        pulumi.decodeString,
      ),
      userStorageKey: pulumi.decodeOptional(
        map['userStorageKey'],
        pulumi.decodeString,
      ),
    );
  }
}
