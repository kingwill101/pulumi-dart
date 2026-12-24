// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_connection_service_principal_connection_service_principal_args_doc}
/// The set of arguments for ConnectionServicePrincipal.
/// {@endtemplate}
/// {@macro pulumi_automation_connection_service_principal_connection_service_principal_args_doc}
class const ConnectionServicePrincipalArgs({
  /// The (Client) ID of the Service Principal.
  required final pulumi.Input<String> applicationId,

  /// The name of the automation account in which the Connection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The thumbprint of the Service Principal Certificate.
  required final pulumi.Input<String> certificateThumbprint,

  /// A description for this Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Connection is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The subscription GUID.
  required final pulumi.Input<String> subscriptionId,

  /// The ID of the Tenant the Service Principal is assigned in.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'automationAccountName': automationAccountName,
      'certificateThumbprint': certificateThumbprint,
      'description': ?description,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': subscriptionId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      certificateThumbprint: pulumi.decodeInput(
        map['certificateThumbprint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
