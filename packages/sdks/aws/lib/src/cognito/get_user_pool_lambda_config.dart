// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_lambda_config_custom_email_sender.dart';
import 'get_user_pool_lambda_config_custom_sms_sender.dart';
import 'get_user_pool_lambda_config_pre_token_generation_config.dart';

class const GetUserPoolLambdaConfig({
  required final pulumi.Input<String> createAuthChallenge,
  required final pulumi.Input<List<GetUserPoolLambdaConfigCustomEmailSender>>
  customEmailSenders,
  required final pulumi.Input<String> customMessage,
  required final pulumi.Input<List<GetUserPoolLambdaConfigCustomSmsSender>>
  customSmsSenders,
  required final pulumi.Input<String> defineAuthChallenge,
  required final pulumi.Input<String> kmsKeyId,
  required final pulumi.Input<String> postAuthentication,
  required final pulumi.Input<String> postConfirmation,
  required final pulumi.Input<String> preAuthentication,
  required final pulumi.Input<String> preSignUp,
  required final pulumi.Input<String> preTokenGeneration,
  required final pulumi.Input<
    List<GetUserPoolLambdaConfigPreTokenGenerationConfig>
  >
  preTokenGenerationConfigs,
  required final pulumi.Input<String> userMigration,
  required final pulumi.Input<String> verifyAuthChallengeResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createAuthChallenge': createAuthChallenge,
      'customEmailSenders':
          pulumi.Input.mapInputValue<
            List<GetUserPoolLambdaConfigCustomEmailSender>,
            List<Map<String, dynamic>>
          >(
            customEmailSenders,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolLambdaConfigCustomEmailSender,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customMessage': customMessage,
      'customSmsSenders':
          pulumi.Input.mapInputValue<
            List<GetUserPoolLambdaConfigCustomSmsSender>,
            List<Map<String, dynamic>>
          >(
            customSmsSenders,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolLambdaConfigCustomSmsSender,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defineAuthChallenge': defineAuthChallenge,
      'kmsKeyId': kmsKeyId,
      'postAuthentication': postAuthentication,
      'postConfirmation': postConfirmation,
      'preAuthentication': preAuthentication,
      'preSignUp': preSignUp,
      'preTokenGeneration': preTokenGeneration,
      'preTokenGenerationConfigs':
          pulumi.Input.mapInputValue<
            List<GetUserPoolLambdaConfigPreTokenGenerationConfig>,
            List<Map<String, dynamic>>
          >(
            preTokenGenerationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserPoolLambdaConfigPreTokenGenerationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userMigration': userMigration,
      'verifyAuthChallengeResponse': verifyAuthChallengeResponse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createAuthChallenge: pulumi.decodeInput(
        map['createAuthChallenge'],
        pulumi.decodeString,
      ),
      customEmailSenders: pulumi.decodeInput(
        map['customEmailSenders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolLambdaConfigCustomEmailSender.fromMap,
        ),
      ),
      customMessage: pulumi.decodeInput(
        map['customMessage'],
        pulumi.decodeString,
      ),
      customSmsSenders: pulumi.decodeInput(
        map['customSmsSenders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolLambdaConfigCustomSmsSender.fromMap,
        ),
      ),
      defineAuthChallenge: pulumi.decodeInput(
        map['defineAuthChallenge'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      postAuthentication: pulumi.decodeInput(
        map['postAuthentication'],
        pulumi.decodeString,
      ),
      postConfirmation: pulumi.decodeInput(
        map['postConfirmation'],
        pulumi.decodeString,
      ),
      preAuthentication: pulumi.decodeInput(
        map['preAuthentication'],
        pulumi.decodeString,
      ),
      preSignUp: pulumi.decodeInput(map['preSignUp'], pulumi.decodeString),
      preTokenGeneration: pulumi.decodeInput(
        map['preTokenGeneration'],
        pulumi.decodeString,
      ),
      preTokenGenerationConfigs: pulumi.decodeInput(
        map['preTokenGenerationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolLambdaConfigPreTokenGenerationConfig.fromMap,
        ),
      ),
      userMigration: pulumi.decodeInput(
        map['userMigration'],
        pulumi.decodeString,
      ),
      verifyAuthChallengeResponse: pulumi.decodeInput(
        map['verifyAuthChallengeResponse'],
        pulumi.decodeString,
      ),
    );
  }
}
