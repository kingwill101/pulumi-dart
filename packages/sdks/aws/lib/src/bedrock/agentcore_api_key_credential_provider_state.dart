// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_api_key_credential_provider_api_key_secret_arn.dart';
import 'agentcore_api_key_credential_provider_api_key_secret_config.dart';

/// Input properties used for looking up and filtering AgentcoreApiKeyCredentialProvider resources.
class const AgentcoreApiKeyCredentialProviderState({
  /// API key value. Exactly one of `apiKey`, `apiKeySecretConfig`, or `apiKeyWo` must be set. This value is stored in plain text in the Terraform state; use `apiKeyWo` to avoid this.
  final pulumi.Input<String?>? apiKey,

  /// ARN of the AWS Secrets Manager secret containing the API key.
  final pulumi.Input<List<AgentcoreApiKeyCredentialProviderApiKeySecretArn>?>?
  apiKeySecretArns,

  /// Reference to a customer-managed AWS Secrets Manager secret that stores the API key. Requires `apiKeySecretSource = "EXTERNAL"`. See below.
  final pulumi.Input<AgentcoreApiKeyCredentialProviderApiKeySecretConfig?>?
  apiKeySecretConfig,

  /// Source of the secret backing the credential provider. Valid values are `MANAGED` (AgentCore creates and manages the secret from the supplied `apiKey`) and `EXTERNAL` (the provider references a customer-managed AWS Secrets Manager secret via `apiKeySecretConfig`). Changing between `MANAGED` and `EXTERNAL` forces replacement of the resource.
  final pulumi.Input<String?>? apiKeySecretSource,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only API key value. Conflicts with `apiKey` and `apiKeySecretConfig`. If set, requires `apiKeyWoVersion` to be set.
  final pulumi.Input<String?>? apiKeyWo,

  /// Version used together with the write-only API key. Required when `apiKeyWo` is set. Changing this value triggers an update to `apiKeyWo`.
  final pulumi.Input<int?>? apiKeyWoVersion,

  /// ARN of the API Key credential provider.
  final pulumi.Input<String?>? credentialProviderArn,

  /// Name of the API Key credential provider. Forces replacement when changed.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeySecretArns':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreApiKeyCredentialProviderApiKeySecretArn>,
            List<Map<String, dynamic>>
          >(
            apiKeySecretArns,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreApiKeyCredentialProviderApiKeySecretArn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiKeySecretConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreApiKeyCredentialProviderApiKeySecretConfig,
            Map<String, dynamic>
          >(apiKeySecretConfig, (value) => value.toMap()),
      'apiKeySecretSource': ?apiKeySecretSource,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'credentialProviderArn': ?credentialProviderArn,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeySecretArns: pulumi.decodeOptionalInput(
        map['apiKeySecretArns'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreApiKeyCredentialProviderApiKeySecretArn.fromMap,
        ),
      ),
      apiKeySecretConfig: pulumi.decodeOptionalObjectInput(
        map['apiKeySecretConfig'],
        AgentcoreApiKeyCredentialProviderApiKeySecretConfig.fromMap,
      ),
      apiKeySecretSource: pulumi.decodeOptionalInput(
        map['apiKeySecretSource'],
        pulumi.decodeString,
      ),
      apiKeyWo: pulumi.decodeOptionalInput(
        map['apiKeyWo'],
        pulumi.decodeString,
      ),
      apiKeyWoVersion: pulumi.decodeOptionalInput(
        map['apiKeyWoVersion'],
        pulumi.decodeInt,
      ),
      credentialProviderArn: pulumi.decodeOptionalInput(
        map['credentialProviderArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
