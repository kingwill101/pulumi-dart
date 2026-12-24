// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_identity_pool_provider_aws.dart';
import 'workload_identity_pool_provider_oidc.dart';
import 'workload_identity_pool_provider_saml.dart';
import 'workload_identity_pool_provider_x509.dart';

/// Input properties used for looking up and filtering WorkloadIdentityPoolProvider resources.
class const WorkloadIdentityPoolProviderState({
  /// A list of the resource names of `WorkloadIdentityPoolProvider`s in the same pool
  /// that are authorized to issue actor tokens for this provider. An actor token
  /// represents the identity of the acting party to whom authority is delegated. At
  /// most 3 actor providers can be specified. Actor providers are only supported for
  /// OIDC providers.
  /// Each entry must be formatted as
  /// `projects/{project}/locations/global/workloadIdentityPools/{workload_identity_pool_id}/providers/{workload_identity_pool_provider_id}`,
  /// where `{project}` matches the `project` configured on this resource (for example,
  /// by referencing `google_iam_workload_identity_pool_provider.&lt;actor&gt;.id`).
  final pulumi.Input<List<String>?>? actorProviders,

  /// [A Common Expression Language](https://github.com/google/cel-spec) expression, in
  /// plain text, to restrict what otherwise valid authentication credentials issued by the
  /// provider should not be accepted.
  /// The expression must output a boolean representing whether to allow the federation.
  /// The following keywords may be referenced in the expressions:
  final pulumi.Input<String?>? attributeCondition,

  /// Maps attributes from authentication credentials issued by an external identity provider
  /// to Google Cloud attributes, such as `subject` and `segment`.
  /// Each key must be a string specifying the Google Cloud IAM attribute to map to.
  /// The following keys are supported:
  /// * `google.subject`: The principal IAM is authenticating. You can reference this value
  /// in IAM bindings. This is also the subject that appears in Cloud Logging logs.
  /// Cannot exceed 127 characters.
  /// * `google.groups`: Groups the external identity belongs to. You can grant groups
  /// access to resources using an IAM `principalSet` binding; access applies to all
  /// members of the group.
  /// You can also provide custom attributes by specifying `attribute.{custom_attribute}`,
  /// where `{custom_attribute}` is the name of the custom attribute to be mapped. You can
  /// define a maximum of 50 custom attributes. The maximum length of a mapped attribute key
  /// is 100 characters, and the key may only contain the characters [a-z0-9_].
  /// You can reference these attributes in IAM policies to define fine-grained access for a
  /// workload to Google Cloud resources. For example:
  /// * `google.subject`:
  /// `principal://iam.googleapis.com/projects/{project}/locations/{location}/workloadIdentityPools/{pool}/subject/{value}`
  /// * `google.groups`:
  /// `principalSet://iam.googleapis.com/projects/{project}/locations/{location}/workloadIdentityPools/{pool}/group/{value}`
  /// * `attribute.{custom_attribute}`:
  /// `principalSet://iam.googleapis.com/projects/{project}/locations/{location}/workloadIdentityPools/{pool}/attribute.{custom_attribute}/{value}`
  /// Each value must be a [Common Expression Language](https://github.com/google/cel-spec)
  /// function that maps an identity provider credential to the normalized attribute specified
  /// by the corresponding map key.
  /// You can use the `assertion` keyword in the expression to access a JSON representation of
  /// the authentication credential issued by the provider.
  /// The maximum length of an attribute mapping expression is 2048 characters. When evaluated,
  /// the total size of all mapped attributes must not exceed 8KB.
  /// For AWS providers, the following rules apply:
  /// - If no attribute mapping is defined, the following default mapping applies:
  /// ```
  /// {
  /// "google.subject":"assertion.arn",
  /// "attribute.aws_role":
  /// "assertion.arn.contains('assumed-role')"
  /// " ? assertion.arn.extract('{account_arn}assumed-role/')"
  /// "   + 'assumed-role/'"
  /// "   + assertion.arn.extract('assumed-role/{role_name}/')"
  /// " : assertion.arn",
  /// }
  /// ```
  /// - If any custom attribute mappings are defined, they must include a mapping to the
  /// `google.subject` attribute.
  /// For OIDC providers, the following rules apply:
  /// - Custom attribute mappings must be defined, and must include a mapping to the
  /// `google.subject` attribute. For example, the following maps the `sub` claim of the
  /// incoming credential to the `subject` attribute on a Google token.
  /// ```
  /// {"google.subject": "assertion.sub"}
  /// ```
  final pulumi.Input<Map<String, String>?>? attributeMapping,

  /// An Amazon Web Services identity provider. Not compatible with the property oidc or saml.
  /// Structure is documented below.
  final pulumi.Input<WorkloadIdentityPoolProviderAws?>? aws,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description for the provider. Cannot exceed 256 characters.
  final pulumi.Input<String?>? description,

  /// Whether the provider is disabled. You cannot use a disabled provider to exchange tokens.
  /// However, existing tokens still grant access.
  final pulumi.Input<bool?>? disabled,

  /// A display name for the provider. Cannot exceed 32 characters.
  final pulumi.Input<String?>? displayName,

  /// The resource name of the provider as
  /// `projects/{project_number}/locations/global/workloadIdentityPools/{workload_identity_pool_id}/providers/{workload_identity_pool_provider_id}`.
  final pulumi.Input<String?>? name,

  /// An OpenId Connect 1.0 identity provider. Not compatible with the property aws or saml.
  /// Structure is documented below.
  final pulumi.Input<WorkloadIdentityPoolProviderOidc?>? oidc,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// An SAML 2.0 identity provider. Not compatible with the property oidc or aws.
  /// Structure is documented below.
  final pulumi.Input<WorkloadIdentityPoolProviderSaml?>? saml,

  /// The state of the provider.
  /// * STATE_UNSPECIFIED: State unspecified.
  /// * ACTIVE: The provider is active, and may be used to validate authentication credentials.
  /// * DELETED: The provider is soft-deleted. Soft-deleted providers are permanently deleted
  /// after approximately 30 days. You can restore a soft-deleted provider using
  /// UndeleteWorkloadIdentityPoolProvider. You cannot reuse the ID of a soft-deleted provider
  /// until it is permanently deleted.
  final pulumi.Input<String?>? state,

  /// The ID used for the pool, which is the final component of the pool resource name. This
  /// value should be 4-32 characters, and may contain the characters [a-z0-9-]. The prefix
  /// `gcp-` is reserved for use by Google, and may not be specified.
  final pulumi.Input<String?>? workloadIdentityPoolId,

  /// The ID for the provider, which becomes the final component of the resource name. This
  /// value must be 4-32 characters, and may contain the characters [a-z0-9-]. The prefix
  /// `gcp-` is reserved for use by Google, and may not be specified.
  final pulumi.Input<String?>? workloadIdentityPoolProviderId,

  /// An X.509-type identity provider represents a CA. It is trusted to assert a
  /// client identity if the client has a certificate that chains up to this CA.
  /// Structure is documented below.
  final pulumi.Input<WorkloadIdentityPoolProviderX509?>? x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorProviders': ?actorProviders,
      'attributeCondition': ?attributeCondition,
      'attributeMapping': ?attributeMapping,
      'aws':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityPoolProviderAws,
            Map<String, dynamic>
          >(aws, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disabled': ?disabled,
      'displayName': ?displayName,
      'name': ?name,
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityPoolProviderOidc,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'project': ?project,
      'saml':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityPoolProviderSaml,
            Map<String, dynamic>
          >(saml, (value) => value.toMap()),
      'state': ?state,
      'workloadIdentityPoolId': ?workloadIdentityPoolId,
      'workloadIdentityPoolProviderId': ?workloadIdentityPoolProviderId,
      'x509':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadIdentityPoolProviderX509,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorProviders: pulumi.decodeOptionalInput(
        map['actorProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributeCondition: pulumi.decodeOptionalInput(
        map['attributeCondition'],
        pulumi.decodeString,
      ),
      attributeMapping: pulumi.decodeOptionalInput(
        map['attributeMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      aws: pulumi.decodeOptionalObjectInput(
        map['aws'],
        WorkloadIdentityPoolProviderAws.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        WorkloadIdentityPoolProviderOidc.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      saml: pulumi.decodeOptionalObjectInput(
        map['saml'],
        WorkloadIdentityPoolProviderSaml.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      workloadIdentityPoolId: pulumi.decodeOptionalInput(
        map['workloadIdentityPoolId'],
        pulumi.decodeString,
      ),
      workloadIdentityPoolProviderId: pulumi.decodeOptionalInput(
        map['workloadIdentityPoolProviderId'],
        pulumi.decodeString,
      ),
      x509: pulumi.decodeOptionalObjectInput(
        map['x509'],
        WorkloadIdentityPoolProviderX509.fromMap,
      ),
    );
  }
}
