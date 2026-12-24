// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AWS Defender CSPM Permissions Management OIDC (open id connect) connection configurations
class const DefenderCspmAwsOfferingCiemCiemOidcResponse({
  /// the azure active directory app name used of authenticating against AWS
  final pulumi.Input<String?>? azureActiveDirectoryAppName,

  /// The cloud role ARN in AWS for Permissions Management used for oidc connection
  final pulumi.Input<String?>? cloudRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryAppName': ?azureActiveDirectoryAppName,
      'cloudRoleArn': ?cloudRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureActiveDirectoryAppName: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryAppName'],
        pulumi.decodeString,
      ),
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
