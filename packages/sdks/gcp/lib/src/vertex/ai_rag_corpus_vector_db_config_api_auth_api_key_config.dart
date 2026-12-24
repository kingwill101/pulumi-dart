// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagCorpusVectorDbConfigApiAuthApiKeyConfig({
  /// The SecretManager secret version resource name storing API key.
  /// e.g. projects/{project}/secrets/{secret}/versions/{version}
  final pulumi.Input<String?>? apiKeySecretVersion,

  /// The API key string.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? apiKeyString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeySecretVersion': ?apiKeySecretVersion,
      'apiKeyString': ?apiKeyString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeySecretVersion: pulumi.decodeOptionalInput(
        map['apiKeySecretVersion'],
        pulumi.decodeString,
      ),
      apiKeyString: pulumi.decodeOptionalInput(
        map['apiKeyString'],
        pulumi.decodeString,
      ),
    );
  }
}
