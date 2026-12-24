// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_azure_blob_store_v2_settings_authentication.dart';

class const FeedDetailsAzureBlobStoreV2Settings({
  /// A message containing fields used to authenticate with Azure Blob Storage.
  required final pulumi.Input<FeedDetailsAzureBlobStoreV2SettingsAuthentication>
  authentication,

  /// Azure URI.
  required final pulumi.Input<String> azureUri,

  /// SA that will read data, this is Storage Transfer Service SA of Customer's
  /// Tenancy Project.
  final pulumi.Input<String?>? chronicleServiceAccount,

  /// Maximum File Age to ingest in days.
  final pulumi.Input<int?>? maxLookbackDays,

  /// Possible values:
  /// NEVER
  /// ON_SUCCESS
  final pulumi.Input<String?>? sourceDeletionOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            FeedDetailsAzureBlobStoreV2SettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'azureUri': azureUri,
      'chronicleServiceAccount': ?chronicleServiceAccount,
      'maxLookbackDays': ?maxLookbackDays,
      'sourceDeletionOption': ?sourceDeletionOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        FeedDetailsAzureBlobStoreV2SettingsAuthentication.fromMap,
      ),
      azureUri: pulumi.decodeInput(map['azureUri'], pulumi.decodeString),
      chronicleServiceAccount: pulumi.decodeOptionalInput(
        map['chronicleServiceAccount'],
        pulumi.decodeString,
      ),
      maxLookbackDays: pulumi.decodeOptionalInput(
        map['maxLookbackDays'],
        pulumi.decodeInt,
      ),
      sourceDeletionOption: pulumi.decodeOptionalInput(
        map['sourceDeletionOption'],
        pulumi.decodeString,
      ),
    );
  }
}
