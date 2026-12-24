// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_plane_aad_or_api_key_auth_option.dart';

/// Defines the options for how the search service authenticates a data plane request. This cannot be set if 'disableLocalAuth' is set to true.
class const DataPlaneAuthOptions({
  /// Indicates that either the API key or an access token from a Microsoft Entra ID tenant can be used for authentication.
  final pulumi.Input<DataPlaneAadOrApiKeyAuthOption?>? aadOrApiKey,

  /// Indicates that only the API key can be used for authentication.
  final pulumi.Input<dynamic>? apiKeyOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadOrApiKey':
          ?pulumi.Input.mapOptionalInputValue<
            DataPlaneAadOrApiKeyAuthOption,
            Map<String, dynamic>
          >(aadOrApiKey, (value) => value.toMap()),
      'apiKeyOnly': ?apiKeyOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadOrApiKey: pulumi.decodeOptionalObjectInput(
        map['aadOrApiKey'],
        DataPlaneAadOrApiKeyAuthOption.fromMap,
      ),
      apiKeyOnly: pulumi.decodeOptionalInput(
        map['apiKeyOnly'],
        (value) => value,
      ),
    );
  }
}
