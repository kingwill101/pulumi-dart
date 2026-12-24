// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_deployed_index_auth_config_auth_provider_response.dart';

/// Used to set up the auth on the DeployedIndex's private endpoint.
class const GoogleCloudAiplatformV1beta1DeployedIndexAuthConfigResponse({
  /// Defines the authentication provider that the DeployedIndex uses.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1DeployedIndexAuthConfigAuthProviderResponse
  >
  authProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProvider':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1DeployedIndexAuthConfigAuthProviderResponse,
            Map<String, dynamic>
          >(authProvider, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProvider: pulumi.decodeObjectInput(
        map['authProvider'],
        GoogleCloudAiplatformV1beta1DeployedIndexAuthConfigAuthProviderResponse
            .fromMap,
      ),
    );
  }
}
