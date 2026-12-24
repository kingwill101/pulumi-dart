// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_container_azure_client_azure_client_args_doc}
/// The set of arguments for AzureClient.
/// {@endtemplate}
/// {@macro pulumi_container_azure_client_azure_client_args_doc}
class const AzureClientArgs({
  /// The Azure Active Directory Application ID.
  required final pulumi.Input<String> applicationId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// The name of this resource.
  final pulumi.Input<String?>? name,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// The Azure Active Directory Tenant ID.
  ///
  ///
  ///
  /// - - -
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'name': ?name,
      'project': ?project,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
