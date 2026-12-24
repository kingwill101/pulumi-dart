import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_key_auth_credentials.dart';
import 'oauth_client_credentials.dart';

/// DataConnector Properties.
class const DataConnectorProperties({
  /// AuthCredentials abstract base class for Auth Purpose.
  required final pulumi.Input<dynamic> credentials,
}) {
  /// Typed view of [credentials].
  pulumi.Output<DataConnectorPropertiesCredentialsUnion> get credentialsValue =>
      pulumi.decodeUnionInput<DataConnectorPropertiesCredentialsUnion>(
        credentials,
        DataConnectorPropertiesCredentialsUnion.fromValue,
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
sealed class DataConnectorPropertiesCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataConnectorPropertiesCredentialsUnion item => item,
    ApiKeyAuthCredentials item =>
      DataConnectorPropertiesCredentialsUnionAsApiKeyAuthCredentials(item),
    OAuthClientCredentials item =>
      DataConnectorPropertiesCredentialsUnionAsOAuthClientCredentials(item),
    Map map => pulumi.decodeObject(
      map,
      DataConnectorPropertiesCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataConnectorPropertiesCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'ApiKeyAuthCredentials' =>
      DataConnectorPropertiesCredentialsUnionAsApiKeyAuthCredentials(
        ApiKeyAuthCredentials.fromMap(map),
      ),
    'OAuthClientCredentials' =>
      DataConnectorPropertiesCredentialsUnionAsOAuthClientCredentials(
        OAuthClientCredentials.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataConnectorPropertiesCredentialsUnion discriminator',
    ),
  };
}

final class const DataConnectorPropertiesCredentialsUnionAsApiKeyAuthCredentials(
  final ApiKeyAuthCredentials value,
) extends DataConnectorPropertiesCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'ApiKeyAuthCredentials',
    ...value.toMap(),
  };
}

final class const DataConnectorPropertiesCredentialsUnionAsOAuthClientCredentials(
  final OAuthClientCredentials value,
) extends DataConnectorPropertiesCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'OAuthClientCredentials',
    ...value.toMap(),
  };
}
