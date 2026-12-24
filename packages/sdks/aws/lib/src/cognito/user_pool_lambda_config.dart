// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_pool_lambda_config_custom_email_sender.dart';
import 'user_pool_lambda_config_custom_sms_sender.dart';
import 'user_pool_lambda_config_pre_token_generation_config.dart';

class const UserPoolLambdaConfig({
  /// ARN of the lambda creating an authentication challenge.
  final pulumi.Input<String?>? createAuthChallenge,

  /// A custom email sender AWS Lambda trigger. See customEmailSender Below.
  final pulumi.Input<UserPoolLambdaConfigCustomEmailSender?>? customEmailSender,

  /// Custom Message AWS Lambda trigger.
  final pulumi.Input<String?>? customMessage,

  /// A custom SMS sender AWS Lambda trigger. See customSmsSender Below.
  final pulumi.Input<UserPoolLambdaConfigCustomSmsSender?>? customSmsSender,

  /// Defines the authentication challenge.
  final pulumi.Input<String?>? defineAuthChallenge,

  /// ARN of KMS Customer master keys. Amazon Cognito uses the key to encrypt codes and temporary passwords sent to CustomEmailSender and CustomSMSSender.
  final pulumi.Input<String?>? kmsKeyId,

  /// Post-authentication AWS Lambda trigger.
  final pulumi.Input<String?>? postAuthentication,

  /// Post-confirmation AWS Lambda trigger.
  final pulumi.Input<String?>? postConfirmation,

  /// Pre-authentication AWS Lambda trigger.
  final pulumi.Input<String?>? preAuthentication,

  /// Pre-registration AWS Lambda trigger.
  final pulumi.Input<String?>? preSignUp,

  /// Allow to customize identity token claims before token generation. Set this parameter for legacy purposes; for new instances of pre token generation triggers, set the lambdaArn of `preTokenGenerationConfig`.
  final pulumi.Input<String?>? preTokenGeneration,

  /// Allow to customize access tokens. See pre_token_configuration_type
  final pulumi.Input<UserPoolLambdaConfigPreTokenGenerationConfig?>?
  preTokenGenerationConfig,

  /// User migration Lambda config type.
  final pulumi.Input<String?>? userMigration,

  /// Verifies the authentication challenge response.
  final pulumi.Input<String?>? verifyAuthChallengeResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createAuthChallenge': ?createAuthChallenge,
      'customEmailSender':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolLambdaConfigCustomEmailSender,
            Map<String, dynamic>
          >(customEmailSender, (value) => value.toMap()),
      'customMessage': ?customMessage,
      'customSmsSender':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolLambdaConfigCustomSmsSender,
            Map<String, dynamic>
          >(customSmsSender, (value) => value.toMap()),
      'defineAuthChallenge': ?defineAuthChallenge,
      'kmsKeyId': ?kmsKeyId,
      'postAuthentication': ?postAuthentication,
      'postConfirmation': ?postConfirmation,
      'preAuthentication': ?preAuthentication,
      'preSignUp': ?preSignUp,
      'preTokenGeneration': ?preTokenGeneration,
      'preTokenGenerationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            UserPoolLambdaConfigPreTokenGenerationConfig,
            Map<String, dynamic>
          >(preTokenGenerationConfig, (value) => value.toMap()),
      'userMigration': ?userMigration,
      'verifyAuthChallengeResponse': ?verifyAuthChallengeResponse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createAuthChallenge: pulumi.decodeOptionalInput(
        map['createAuthChallenge'],
        pulumi.decodeString,
      ),
      customEmailSender: pulumi.decodeOptionalObjectInput(
        map['customEmailSender'],
        UserPoolLambdaConfigCustomEmailSender.fromMap,
      ),
      customMessage: pulumi.decodeOptionalInput(
        map['customMessage'],
        pulumi.decodeString,
      ),
      customSmsSender: pulumi.decodeOptionalObjectInput(
        map['customSmsSender'],
        UserPoolLambdaConfigCustomSmsSender.fromMap,
      ),
      defineAuthChallenge: pulumi.decodeOptionalInput(
        map['defineAuthChallenge'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      postAuthentication: pulumi.decodeOptionalInput(
        map['postAuthentication'],
        pulumi.decodeString,
      ),
      postConfirmation: pulumi.decodeOptionalInput(
        map['postConfirmation'],
        pulumi.decodeString,
      ),
      preAuthentication: pulumi.decodeOptionalInput(
        map['preAuthentication'],
        pulumi.decodeString,
      ),
      preSignUp: pulumi.decodeOptionalInput(
        map['preSignUp'],
        pulumi.decodeString,
      ),
      preTokenGeneration: pulumi.decodeOptionalInput(
        map['preTokenGeneration'],
        pulumi.decodeString,
      ),
      preTokenGenerationConfig: pulumi.decodeOptionalObjectInput(
        map['preTokenGenerationConfig'],
        UserPoolLambdaConfigPreTokenGenerationConfig.fromMap,
      ),
      userMigration: pulumi.decodeOptionalInput(
        map['userMigration'],
        pulumi.decodeString,
      ),
      verifyAuthChallengeResponse: pulumi.decodeOptionalInput(
        map['verifyAuthChallengeResponse'],
        pulumi.decodeString,
      ),
    );
  }
}
