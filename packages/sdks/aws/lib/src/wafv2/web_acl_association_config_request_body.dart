// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_association_config_request_body_api_gateway.dart';
import 'web_acl_association_config_request_body_app_runner_service.dart';
import 'web_acl_association_config_request_body_cloudfront.dart';
import 'web_acl_association_config_request_body_cognito_user_pool.dart';
import 'web_acl_association_config_request_body_verified_access_instance.dart';

class const WebAclAssociationConfigRequestBody({
  /// Customizes the request body that your protected Amazon API Gateway REST APIs forward to AWS WAF for inspection. Applicable only when `scope` is set to `CLOUDFRONT`. See `apiGateway` below for details.
  final pulumi.Input<WebAclAssociationConfigRequestBodyApiGateway?>? apiGateway,

  /// Customizes the request body that your protected Amazon App Runner services forward to AWS WAF for inspection. Applicable only when `scope` is set to `REGIONAL`. See `appRunnerService` below for details.
  final pulumi.Input<WebAclAssociationConfigRequestBodyAppRunnerService?>?
  appRunnerService,

  /// Customizes the request body that your protected Amazon CloudFront distributions forward to AWS WAF for inspection. Applicable only when `scope` is set to `REGIONAL`. See `cloudfront` below for details.
  final pulumi.Input<WebAclAssociationConfigRequestBodyCloudfront?>? cloudfront,

  /// Customizes the request body that your protected Amazon Cognito user pools forward to AWS WAF for inspection. Applicable only when `scope` is set to `REGIONAL`. See `cognitoUserPool` below for details.
  final pulumi.Input<WebAclAssociationConfigRequestBodyCognitoUserPool?>?
  cognitoUserPool,

  /// Customizes the request body that your protected AWS Verified Access instances forward to AWS WAF for inspection. Applicable only when `scope` is set to `REGIONAL`. See `verifiedAccessInstance` below for details.
  final pulumi.Input<WebAclAssociationConfigRequestBodyVerifiedAccessInstance?>?
  verifiedAccessInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiGateway':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfigRequestBodyApiGateway,
            Map<String, dynamic>
          >(apiGateway, (value) => value.toMap()),
      'appRunnerService':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfigRequestBodyAppRunnerService,
            Map<String, dynamic>
          >(appRunnerService, (value) => value.toMap()),
      'cloudfront':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfigRequestBodyCloudfront,
            Map<String, dynamic>
          >(cloudfront, (value) => value.toMap()),
      'cognitoUserPool':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfigRequestBodyCognitoUserPool,
            Map<String, dynamic>
          >(cognitoUserPool, (value) => value.toMap()),
      'verifiedAccessInstance':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfigRequestBodyVerifiedAccessInstance,
            Map<String, dynamic>
          >(verifiedAccessInstance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiGateway: pulumi.decodeOptionalObjectInput(
        map['apiGateway'],
        WebAclAssociationConfigRequestBodyApiGateway.fromMap,
      ),
      appRunnerService: pulumi.decodeOptionalObjectInput(
        map['appRunnerService'],
        WebAclAssociationConfigRequestBodyAppRunnerService.fromMap,
      ),
      cloudfront: pulumi.decodeOptionalObjectInput(
        map['cloudfront'],
        WebAclAssociationConfigRequestBodyCloudfront.fromMap,
      ),
      cognitoUserPool: pulumi.decodeOptionalObjectInput(
        map['cognitoUserPool'],
        WebAclAssociationConfigRequestBodyCognitoUserPool.fromMap,
      ),
      verifiedAccessInstance: pulumi.decodeOptionalObjectInput(
        map['verifiedAccessInstance'],
        WebAclAssociationConfigRequestBodyVerifiedAccessInstance.fromMap,
      ),
    );
  }
}
