// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOauth2CredentialProviderOauth2ProviderConfigCustomOauth2ProviderConfigOnBehalfOfTokenExchangeConfigTokenExchangeGrantTypeConfig({
  /// Content type for the actor token in the token exchange. Valid values: `NONE`, `M2M`, `AWS_IAM_ID_TOKEN_JWT`.
  required final pulumi.Input<String> actorTokenContent,

  /// Set of scopes for the actor token. Only valid when `actorTokenContent` is `M2M`.
  final pulumi.Input<List<String>?>? actorTokenScopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorTokenContent': actorTokenContent,
      'actorTokenScopes': ?actorTokenScopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorTokenContent: pulumi.decodeInput(
        map['actorTokenContent'],
        pulumi.decodeString,
      ),
      actorTokenScopes: pulumi.decodeOptionalInput(
        map['actorTokenScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
