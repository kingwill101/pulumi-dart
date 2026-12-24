// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idc_application_authorized_token_issuer.dart';
import 'idc_application_service_integration.dart';

/// {@template pulumi_redshift_idc_application_idc_application_args_doc}
/// The set of arguments for IdcApplication.
/// {@endtemplate}
/// {@macro pulumi_redshift_idc_application_idc_application_args_doc}
class const IdcApplicationArgs({
  /// Type of application being created. Valid values are `None` or `Lakehouse`.
  final pulumi.Input<String?>? applicationType,

  /// Token issuer list for the Amazon Redshift IAM Identity Center application instance. Refer to the authorizedTokenIssuer documentation for more details.
  final pulumi.Input<IdcApplicationAuthorizedTokenIssuer?>?
  authorizedTokenIssuer,

  /// IAM role ARN for the Amazon Redshift IAM Identity Center application instance.
  required final pulumi.Input<String> iamRoleArn,

  /// Display name for the Amazon Redshift IAM Identity Center application instance.
  required final pulumi.Input<String> idcDisplayName,

  /// ARN of the IAM Identity Center instance where Amazon Redshift creates a new managed application.
  required final pulumi.Input<String> idcInstanceArn,

  /// Namespace for the Amazon Redshift IAM Identity Center application instance.
  final pulumi.Input<String?>? identityNamespace,

  /// Name of the Redshift application in IAM Identity Center.
  required final pulumi.Input<String> redshiftIdcApplicationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Collection of service integrations for the Redshift IAM Identity Center application. Refer to the serviceIntegration documentation for more details.
  final pulumi.Input<IdcApplicationServiceIntegration?>? serviceIntegration,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationType': ?applicationType,
      'authorizedTokenIssuer':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationAuthorizedTokenIssuer,
            Map<String, dynamic>
          >(authorizedTokenIssuer, (value) => value.toMap()),
      'iamRoleArn': iamRoleArn,
      'idcDisplayName': idcDisplayName,
      'idcInstanceArn': idcInstanceArn,
      'identityNamespace': ?identityNamespace,
      'redshiftIdcApplicationName': redshiftIdcApplicationName,
      'region': ?region,
      'serviceIntegration':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegration,
            Map<String, dynamic>
          >(serviceIntegration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      authorizedTokenIssuer: pulumi.decodeOptionalObjectInput(
        map['authorizedTokenIssuer'],
        IdcApplicationAuthorizedTokenIssuer.fromMap,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      idcDisplayName: pulumi.decodeInput(
        map['idcDisplayName'],
        pulumi.decodeString,
      ),
      idcInstanceArn: pulumi.decodeInput(
        map['idcInstanceArn'],
        pulumi.decodeString,
      ),
      identityNamespace: pulumi.decodeOptionalInput(
        map['identityNamespace'],
        pulumi.decodeString,
      ),
      redshiftIdcApplicationName: pulumi.decodeInput(
        map['redshiftIdcApplicationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceIntegration: pulumi.decodeOptionalObjectInput(
        map['serviceIntegration'],
        IdcApplicationServiceIntegration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
