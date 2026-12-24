// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication_type_enum_value.dart';
import 'cognito_user_pool_config.dart';
import 'lambda_authorizer_config.dart';
import 'open_idconnect_config.dart';

/// Definition of AdditionalAuthenticationProvider
class const AdditionalAuthenticationProvider({
  /// &lt;p&gt;The authentication type: API key, Identity and Access Management (IAM), OpenID Connect (OIDC), Amazon Cognito user pools, or Lambda.&lt;/p&gt;
  final pulumi.Input<AuthenticationTypeEnumValue?>? authenticationType,

  /// &lt;p&gt;Configuration for Lambda function authorization.&lt;/p&gt;
  final pulumi.Input<LambdaAuthorizerConfig?>? lambdaAuthorizerConfig,

  /// &lt;p&gt;The OIDC configuration.&lt;/p&gt;
  final pulumi.Input<OpenIDConnectConfig?>? openIDConnectConfig,

  /// &lt;p&gt;The Amazon Cognito user pool configuration.&lt;/p&gt;
  final pulumi.Input<CognitoUserPoolConfig?>? userPoolConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthenticationTypeEnumValue,
            Map<String, dynamic>
          >(authenticationType, (value) => value.toMap()),
      'lambdaAuthorizerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LambdaAuthorizerConfig,
            Map<String, dynamic>
          >(lambdaAuthorizerConfig, (value) => value.toMap()),
      'openIDConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OpenIDConnectConfig,
            Map<String, dynamic>
          >(openIDConnectConfig, (value) => value.toMap()),
      'userPoolConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CognitoUserPoolConfig,
            Map<String, dynamic>
          >(userPoolConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalObjectInput(
        map['authenticationType'],
        AuthenticationTypeEnumValue.fromMap,
      ),
      lambdaAuthorizerConfig: pulumi.decodeOptionalObjectInput(
        map['lambdaAuthorizerConfig'],
        LambdaAuthorizerConfig.fromMap,
      ),
      openIDConnectConfig: pulumi.decodeOptionalObjectInput(
        map['openIDConnectConfig'],
        OpenIDConnectConfig.fromMap,
      ),
      userPoolConfig: pulumi.decodeOptionalObjectInput(
        map['userPoolConfig'],
        CognitoUserPoolConfig.fromMap,
      ),
    );
  }
}
