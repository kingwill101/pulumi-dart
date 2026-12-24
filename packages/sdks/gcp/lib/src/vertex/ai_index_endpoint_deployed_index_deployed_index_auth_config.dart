// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_index_endpoint_deployed_index_deployed_index_auth_config_auth_provider.dart';

class const AiIndexEndpointDeployedIndexDeployedIndexAuthConfig({
  /// Defines the authentication provider that the DeployedIndex uses.
  /// Structure is documented below.
  final pulumi.Input<
    AiIndexEndpointDeployedIndexDeployedIndexAuthConfigAuthProvider?
  >?
  authProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authProvider':
          ?pulumi.Input.mapOptionalInputValue<
            AiIndexEndpointDeployedIndexDeployedIndexAuthConfigAuthProvider,
            Map<String, dynamic>
          >(authProvider, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authProvider: pulumi.decodeOptionalObjectInput(
        map['authProvider'],
        AiIndexEndpointDeployedIndexDeployedIndexAuthConfigAuthProvider.fromMap,
      ),
    );
  }
}
