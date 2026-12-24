// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_client.dart';

/// {@template pulumi_identityplatform_tenant_tenant_args_doc}
/// The set of arguments for Tenant.
/// {@endtemplate}
/// {@macro pulumi_identityplatform_tenant_tenant_args_doc}
class const TenantArgs({
  /// Whether to allow email/password user authentication.
  final pulumi.Input<bool?>? allowPasswordSignup,

  /// Options related to how clients making requests on behalf of a tenant should be configured.
  /// Structure is documented below.
  final pulumi.Input<TenantClient?>? client,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether authentication is disabled for the tenant. If true, the users under
  /// the disabled tenant are not allowed to sign-in. Admins of the disabled tenant
  /// are not able to manage its users.
  final pulumi.Input<bool?>? disableAuth,

  /// Human friendly display name of the tenant.
  required final pulumi.Input<String> displayName,

  /// Whether to enable email link user authentication.
  final pulumi.Input<bool?>? enableEmailLinkSignin,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPasswordSignup': ?allowPasswordSignup,
      'client':
          ?pulumi.Input.mapOptionalInputValue<
            TenantClient,
            Map<String, dynamic>
          >(client, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'disableAuth': ?disableAuth,
      'displayName': displayName,
      'enableEmailLinkSignin': ?enableEmailLinkSignin,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPasswordSignup: pulumi.decodeOptionalInput(
        map['allowPasswordSignup'],
        pulumi.decodeBool,
      ),
      client: pulumi.decodeOptionalObjectInput(
        map['client'],
        TenantClient.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disableAuth: pulumi.decodeOptionalInput(
        map['disableAuth'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enableEmailLinkSignin: pulumi.decodeOptionalInput(
        map['enableEmailLinkSignin'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
