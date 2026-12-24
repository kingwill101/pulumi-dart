// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer.dart';

class const GetRegistryDiscoveryConfigurationAuthorizerConfiguration({
  /// Configuration for a custom JWT authorizer. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer
    >
  >
  customJwtAuthorizers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customJwtAuthorizers':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer
            >,
            List<Map<String, dynamic>>
          >(
            customJwtAuthorizers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customJwtAuthorizers: pulumi.decodeInput(
        map['customJwtAuthorizers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer
              .fromMap,
        ),
      ),
    );
  }
}
