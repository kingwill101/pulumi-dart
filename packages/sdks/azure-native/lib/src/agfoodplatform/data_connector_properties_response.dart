import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_auth_credentials_response.dart';
import 'oauth_client_credentials_response.dart';

/// DataConnector Properties.
class const DataConnectorPropertiesResponse({
  /// AuthCredentials abstract base class for Auth Purpose.
  required final pulumi.Input<dynamic> credentials,
}) {
  /// Typed view of [credentials].
  pulumi.Output<DataConnectorPropertiesResponseCredentialsUnion>
  get credentialsValue =>
      pulumi.decodeUnionInput<DataConnectorPropertiesResponseCredentialsUnion>(
        credentials,
        DataConnectorPropertiesResponseCredentialsUnion.fromValue,
      );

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

  factory fromValue(dynamic value) => switch (value) {
    DataConnectorPropertiesResponseCredentialsUnion item => item,
    ApiKeyAuthCredentialsResponse item =>
      DataConnectorPropertiesResponseCredentialsUnionAsApiKeyAuthCredentialsResponse(
        item,
      ),
    OAuthClientCredentialsResponse item =>
      DataConnectorPropertiesResponseCredentialsUnionAsOAuthClientCredentialsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataConnectorPropertiesResponseCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataConnectorPropertiesResponseCredentialsUnion value',
    ),
  };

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
