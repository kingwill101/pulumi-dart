// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_azure_blob_store_settings_authentication.dart';

class const FeedDetailsAzureBlobStoreSettings({
  /// Azure auth.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAzureBlobStoreSettingsAuthentication?>?
  authentication,

  /// Azure URI.
  final pulumi.Input<String?>? azureUri,

  /// Possible values:
  /// SOURCE_DELETION_NEVER
  /// SOURCE_DELETION_ON_SUCCESS
  /// SOURCE_DELETION_ON_SUCCESS_FILES_ONLY
  final pulumi.Input<String?>? sourceDeletionOption,

  /// Possible values:
  /// FILES
  /// FOLDERS
  /// FOLDERS_RECURSIVE
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAzureBlobStoreSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'azureUri': ?azureUri,
      'sourceDeletionOption': ?sourceDeletionOption,
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsAzureBlobStoreSettingsAuthentication.fromMap,
      ),
      azureUri: pulumi.decodeOptionalInput(
        map['azureUri'],
        pulumi.decodeString,
      ),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
