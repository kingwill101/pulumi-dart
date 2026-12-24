// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAzureBlobStoreSettingsAuthentication({
  /// SAS Token.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  ///
  /// &lt;a name="nestedDetailsAzureBlobStoreV2SettingsAuthenticationAzureV2WorkloadIdentityFederation"&gt;&lt;/a&gt;The `azureV2WorkloadIdentityFederation` block supports:
  final pulumi.Input<String?>? sasToken,

  /// Shared Key.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  /// &lt;a name="nestedDetailsAzureBlobStoreV2Settings"&gt;&lt;/a&gt;The `azureBlobStoreV2Settings` block supports:
  final pulumi.Input<String?>? sharedKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasToken': ?sasToken, 'sharedKey': ?sharedKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptionalInput(
        map['sharedKey'],
        pulumi.decodeString,
      ),
    );
  }
}
