import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_auth_credentials_response.dart';
import 'oauth_client_credentials_response.dart';

/// DataConnector Properties.
class const DataConnectorPropertiesResponse({
  /// AuthCredentials abstract base class for Auth Purpose.
  required final pulumi.Input<dynamic> credentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentials': credentials};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeInput(map['credentials'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class DataConnectorPropertiesResponseCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'ApiKeyAuthCredentials' =>
      DataConnectorPropertiesResponseCredentialsUnionAsApiKeyAuthCredentialsResponse(
        ApiKeyAuthCredentialsResponse.fromMap(map),
      ),
    'OAuthClientCredentials' =>
      DataConnectorPropertiesResponseCredentialsUnionAsOAuthClientCredentialsResponse(
        OAuthClientCredentialsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataConnectorPropertiesResponseCredentialsUnion discriminator',
    ),
  };
}

final class const DataConnectorPropertiesResponseCredentialsUnionAsApiKeyAuthCredentialsResponse(
  final ApiKeyAuthCredentialsResponse value,
) extends DataConnectorPropertiesResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'ApiKeyAuthCredentials',
    ...value.toMap(),
  };
}

final class const DataConnectorPropertiesResponseCredentialsUnionAsOAuthClientCredentialsResponse(
  final OAuthClientCredentialsResponse value,
) extends DataConnectorPropertiesResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'OAuthClientCredentials',
    ...value.toMap(),
  };
}
