import 'package:pulumi/pulumi.dart' as pulumi;

/// Represent how to pass parameters to fetch access token
enum GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  requestTypeUnspecified("REQUEST_TYPE_UNSPECIFIED"),
  requestBody("REQUEST_BODY"),
  queryParameters("QUERY_PARAMETERS"),
  encodedHeader("ENCODED_HEADER");

  static GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType
  fromValue(String value) => switch (value) {
    "REQUEST_TYPE_UNSPECIFIED" => .requestTypeUnspecified,
    "REQUEST_BODY" => .requestBody,
    "QUERY_PARAMETERS" => .queryParameters,
    "ENCODED_HEADER" => .encodedHeader,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaOAuth2ResourceOwnerCredentialsRequestType value: $value',
    ),
  };
}
