// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_security_connector_application_args_doc}
/// Arguments for getSecurityConnectorApplication.
/// {@endtemplate}
/// {@macro pulumi_security_get_security_connector_application_args_doc}
class const GetSecurityConnectorApplicationArgs({
  /// The security Application key - unique key for the standard application
  required final pulumi.Input<String> applicationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security connector name.
  required final pulumi.Input<String> securityConnectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'resourceGroupName': resourceGroupName,
      'securityConnectorName': securityConnectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityConnectorName: pulumi.decodeInput(
        map['securityConnectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
