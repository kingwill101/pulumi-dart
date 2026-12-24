// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_azure_blob_store_v2_settings_authentication_azure_v2_workload_identity_federation.dart';

class const FeedDetailsAzureBlobStoreV2SettingsAuthentication({
  /// Access Key also known as shared key.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> accessKey,

  /// Azure V2 Workload Identity Federation.
  /// Structure is documented below.
  required final pulumi.Input<
    FeedDetailsAzureBlobStoreV2SettingsAuthenticationAzureV2WorkloadIdentityFederation
  >
  azureV2WorkloadIdentityFederation,

  /// SAS Token.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  ///
  /// &lt;a name="nestedDetailsAzureBlobStoreV2SettingsAuthenticationAzureV2WorkloadIdentityFederation"&gt;&lt;/a&gt;The `azureV2WorkloadIdentityFederation` block supports:
  required final pulumi.Input<String> sasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': accessKey,
      'azureV2WorkloadIdentityFederation':
          pulumi.Input.mapInputValue<
            FeedDetailsAzureBlobStoreV2SettingsAuthenticationAzureV2WorkloadIdentityFederation,
            Map<String, dynamic>
          >(azureV2WorkloadIdentityFederation, (value) => value.toMap()),
      'sasToken': sasToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeInput(map['accessKey'], pulumi.decodeString),
      azureV2WorkloadIdentityFederation: pulumi.decodeObjectInput(
        map['azureV2WorkloadIdentityFederation'],
        FeedDetailsAzureBlobStoreV2SettingsAuthenticationAzureV2WorkloadIdentityFederation
            .fromMap,
      ),
      sasToken: pulumi.decodeInput(map['sasToken'], pulumi.decodeString),
    );
  }
}
