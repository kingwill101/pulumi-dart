// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_provider_auth_provider_type_params_api_key.dart';
import 'auth_provider_auth_provider_type_params_connector_reference_auth_provider.dart';
import 'auth_provider_auth_provider_type_params_three_legged_oauth.dart';
import 'auth_provider_auth_provider_type_params_two_legged_oauth.dart';
import 'auth_provider_auth_provider_type_params_xaa_auth_provider.dart';

class const AuthProviderAuthProviderTypeParams({
  /// Message describing ApiKeyParams object.
  /// Structure is documented below.
  final pulumi.Input<AuthProviderAuthProviderTypeParamsApiKey?>? apiKey,

  /// Parameters for Connector Reference authentication.
  /// Structure is documented below.
  final pulumi.Input<
    AuthProviderAuthProviderTypeParamsConnectorReferenceAuthProvider?
  >?
  connectorReferenceAuthProvider,

  /// (Output)
  /// Message describing GeminiEnterpriseAuthProviderParams object.
  /// Since GeminiEnterpriseAuthProviderParams currently takes no subfields, defining this empty block selects the geAuthProvider type.
  final pulumi.Input<List<Map<String, dynamic>>?>? geAuthProviders,

  /// Message describing ThreeLeggedOAuth object.
  /// Structure is documented below.
  final pulumi.Input<AuthProviderAuthProviderTypeParamsThreeLeggedOauth?>?
  threeLeggedOauth,

  /// Message describing TwoLeggedOAuth object.
  /// Structure is documented below.
  final pulumi.Input<AuthProviderAuthProviderTypeParamsTwoLeggedOauth?>?
  twoLeggedOauth,

  /// Parameters for Cross-App Access authentication.
  /// Structure is documented below.
  final pulumi.Input<AuthProviderAuthProviderTypeParamsXaaAuthProvider?>?
  xaaAuthProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          ?pulumi.Input.mapOptionalInputValue<
            AuthProviderAuthProviderTypeParamsApiKey,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'connectorReferenceAuthProvider':
          ?pulumi.Input.mapOptionalInputValue<
            AuthProviderAuthProviderTypeParamsConnectorReferenceAuthProvider,
            Map<String, dynamic>
          >(connectorReferenceAuthProvider, (value) => value.toMap()),
      'geAuthProviders': ?geAuthProviders,
      'threeLeggedOauth':
          ?pulumi.Input.mapOptionalInputValue<
            AuthProviderAuthProviderTypeParamsThreeLeggedOauth,
            Map<String, dynamic>
          >(threeLeggedOauth, (value) => value.toMap()),
      'twoLeggedOauth':
          ?pulumi.Input.mapOptionalInputValue<
            AuthProviderAuthProviderTypeParamsTwoLeggedOauth,
            Map<String, dynamic>
          >(twoLeggedOauth, (value) => value.toMap()),
      'xaaAuthProvider':
          ?pulumi.Input.mapOptionalInputValue<
            AuthProviderAuthProviderTypeParamsXaaAuthProvider,
            Map<String, dynamic>
          >(xaaAuthProvider, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalObjectInput(
        map['apiKey'],
        AuthProviderAuthProviderTypeParamsApiKey.fromMap,
      ),
      connectorReferenceAuthProvider: pulumi.decodeOptionalObjectInput(
        map['connectorReferenceAuthProvider'],
        AuthProviderAuthProviderTypeParamsConnectorReferenceAuthProvider
            .fromMap,
      ),
      geAuthProviders: pulumi.decodeOptionalInput(
        map['geAuthProviders'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      threeLeggedOauth: pulumi.decodeOptionalObjectInput(
        map['threeLeggedOauth'],
        AuthProviderAuthProviderTypeParamsThreeLeggedOauth.fromMap,
      ),
      twoLeggedOauth: pulumi.decodeOptionalObjectInput(
        map['twoLeggedOauth'],
        AuthProviderAuthProviderTypeParamsTwoLeggedOauth.fromMap,
      ),
      xaaAuthProvider: pulumi.decodeOptionalObjectInput(
        map['xaaAuthProvider'],
        AuthProviderAuthProviderTypeParamsXaaAuthProvider.fromMap,
      ),
    );
  }
}
