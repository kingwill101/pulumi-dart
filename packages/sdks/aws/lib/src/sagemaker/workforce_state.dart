// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_cognito_config.dart';
import 'workforce_oidc_config.dart';
import 'workforce_source_ip_config.dart';
import 'workforce_workforce_vpc_config.dart';

/// Input properties used for looking up and filtering Workforce resources.
class const WorkforceState({
  /// ARN assigned by AWS to this Workforce.
  final pulumi.Input<String?>? arn,

  /// Use this parameter to configure an Amazon Cognito private workforce. A single Cognito workforce is created using and corresponds to a single Amazon Cognito user pool. Conflicts with `oidcConfig`. see Cognito Config details below.
  final pulumi.Input<WorkforceCognitoConfig?>? cognitoConfig,

  /// Use this parameter to configure a private workforce using your own OIDC Identity Provider. Conflicts with `cognitoConfig`. see OIDC Config details below.
  final pulumi.Input<WorkforceOidcConfig?>? oidcConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A list of IP address ranges Used to create an allow list of IP addresses for a private workforce. By default, a workforce isn't restricted to specific IP addresses. see Source IP Config details below.
  final pulumi.Input<WorkforceSourceIpConfig?>? sourceIpConfig,

  /// The subdomain for your OIDC Identity Provider.
  final pulumi.Input<String?>? subdomain,

  /// The name of the Workforce (must be unique).
  final pulumi.Input<String?>? workforceName,

  /// configure a workforce using VPC. see Workforce VPC Config details below.
  final pulumi.Input<WorkforceWorkforceVpcConfig?>? workforceVpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cognitoConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforceCognitoConfig,
            Map<String, dynamic>
          >(cognitoConfig, (value) => value.toMap()),
      'oidcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforceOidcConfig,
            Map<String, dynamic>
          >(oidcConfig, (value) => value.toMap()),
      'region': ?region,
      'sourceIpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforceSourceIpConfig,
            Map<String, dynamic>
          >(sourceIpConfig, (value) => value.toMap()),
      'subdomain': ?subdomain,
      'workforceName': ?workforceName,
      'workforceVpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforceWorkforceVpcConfig,
            Map<String, dynamic>
          >(workforceVpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cognitoConfig: pulumi.decodeOptionalObjectInput(
        map['cognitoConfig'],
        WorkforceCognitoConfig.fromMap,
      ),
      oidcConfig: pulumi.decodeOptionalObjectInput(
        map['oidcConfig'],
        WorkforceOidcConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceIpConfig: pulumi.decodeOptionalObjectInput(
        map['sourceIpConfig'],
        WorkforceSourceIpConfig.fromMap,
      ),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      workforceName: pulumi.decodeOptionalInput(
        map['workforceName'],
        pulumi.decodeString,
      ),
      workforceVpcConfig: pulumi.decodeOptionalObjectInput(
        map['workforceVpcConfig'],
        WorkforceWorkforceVpcConfig.fromMap,
      ),
    );
  }
}
