// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitive_account_connection_api_key_account_connection_api_key_args_doc}
/// The set of arguments for AccountConnectionApiKey.
/// {@endtemplate}
/// {@macro pulumi_cognitive_account_connection_api_key_account_connection_api_key_args_doc}
class const AccountConnectionApiKeyArgs({
  /// The API key for authentication. This field is sensitive.
  required final pulumi.Input<String> apiKey,

  /// The category of the connection. Possible values are `AIServices`, `ApiKey`, `ApiManagement`, `AppConfig`, `AppInsights`, `AzureOpenAI`, `BingLLMSearch`, `CognitiveSearch`, `CognitiveService`, `GroundingWithBingSearch`, `GroundingWithCustomSearch`, `ModelGateway`, `OpenAI`, `Pinecone`, `Serp`, and `Serverless`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> category,

  /// The ID of the Cognitive Services Account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> cognitiveAccountId,

  /// A mapping of metadata key-value pairs for the connection.
  ///
  /// &gt; **Note:** The `metadata` map must include `ResourceId` when `category` is `AIServices`, `ApiType` when `category` is `AzureOpenAI`, `Location` when `category` is `BingLLMSearch`, and `Kind` when `category` is `CognitiveService`. To check any additional metadata returned by Azure, create an equivalent connection in the Foundry portal and inspect it with `az rest --method get --url "{connection_resource_id}?api-version=2026-03-01"`.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name of the Cognitive Services Account Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The target endpoint or resource for the connection.
  ///
  /// &gt; **Note:** `target` must be specified unless `category` is set to `OpenAI`, `Pinecone`, or `Serp`.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'category': category,
      'cognitiveAccountId': cognitiveAccountId,
      'metadata': ?metadata,
      'name': ?name,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      cognitiveAccountId: pulumi.decodeInput(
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
