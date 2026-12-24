// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccountConnectionAccountManagedIdentity resources.
class const AccountConnectionAccountManagedIdentityState({
  /// The category of the connection. Possible values are `AIServices`, `AzureKeyVault`, `AzureOpenAI`, and `AzureStorageAccount`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only one Account Managed Identity connection with the `AzureKeyVault` category can exist per Cognitive Services Account.
  final pulumi.Input<String?>? category,

  /// The ID of the Cognitive Services Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? cognitiveAccountId,

  /// A mapping of metadata key-value pairs for the connection.
  ///
  /// &gt; **Note:** The `metadata` map must include `ResourceId` when `category` is `AIServices`, `AzureKeyVault`, or `AzureStorageAccount`, and must include `ApiType` when `category` is `AzureOpenAI`. To check any additional metadata returned by Azure, create an equivalent connection in the Foundry portal and inspect it with `az rest --method get --url "{connection_resource_id}?api-version=2026-03-01"`.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the Cognitive Services Account Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The target endpoint or resource for the connection.
  ///
  /// &gt; **Note:** `target` must be the Key Vault URI when `category` is `AzureKeyVault`.
  ///
  /// &gt; **Note:** `target` must be an absolute HTTPS URL when `category` is `AzureStorageAccount`.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'cognitiveAccountId': ?cognitiveAccountId,
      'metadata': ?metadata,
      'name': ?name,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      cognitiveAccountId: pulumi.decodeOptionalInput(
        map['cognitiveAccountId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
