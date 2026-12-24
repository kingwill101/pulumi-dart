// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_providers_provider_connection_parameter.dart';

class const GetActionGatewayProvidersProvider({
  /// The credential kinds the provider accepts.
  required final pulumi.Input<List<String>> authTypes,

  /// The parameters a connection to the provider accepts.
  required final pulumi.Input<
    List<GetActionGatewayProvidersProviderConnectionParameter>
  >
  connectionParameters,

  /// The parameter's description.
  required final pulumi.Input<String> description,

  /// The human-readable name of the provider.
  required final pulumi.Input<String> displayName,

  /// The provider slug, used as `toolProvider` on connections.
  required final pulumi.Input<String> name,

  /// The OAuth scopes the provider offers.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTypes': authTypes,
      'connectionParameters':
          pulumi.Input.mapInputValue<
            List<GetActionGatewayProvidersProviderConnectionParameter>,
            List<Map<String, dynamic>>
          >(
            connectionParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGatewayProvidersProviderConnectionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'displayName': displayName,
      'name': name,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTypes: pulumi.decodeInput(
        map['authTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionParameters: pulumi.decodeInput(
        map['connectionParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayProvidersProviderConnectionParameter.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
