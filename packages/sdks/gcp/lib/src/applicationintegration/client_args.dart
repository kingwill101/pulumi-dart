// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_cloud_kms_config.dart';

/// {@template pulumi_applicationintegration_client_client_args_doc}
/// The set of arguments for Client.
/// {@endtemplate}
/// {@macro pulumi_applicationintegration_client_client_args_doc}
class const ClientArgs({
  /// Cloud KMS config for AuthModule to encrypt/decrypt credentials.
  /// Structure is documented below.
  final pulumi.Input<ClientCloudKmsConfig?>? cloudKmsConfig,

  /// Indicates if sample integrations should be created along with provisioning.
  final pulumi.Input<bool?>? createSampleIntegrations,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Location in which client needs to be provisioned.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudKmsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClientCloudKmsConfig,
            Map<String, dynamic>
          >(cloudKmsConfig, (value) => value.toMap()),
      'createSampleIntegrations': ?createSampleIntegrations,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudKmsConfig: pulumi.decodeOptionalObjectInput(
        map['cloudKmsConfig'],
        ClientCloudKmsConfig.fromMap,
      ),
      createSampleIntegrations: pulumi.decodeOptionalInput(
        map['createSampleIntegrations'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
