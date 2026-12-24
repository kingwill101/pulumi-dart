import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_v1_audit_config_response_beyondcorp_v1alpha.dart';
import 'google_iam_v1_binding_response_beyondcorp_v1alpha.dart';
import 'organization_partner_tenant_browser_dlp_rule_iam_policy_beyondcorp_v1alpha_args.dart';

/// Sets the access control policy on the specified resource. Replaces any existing policy. Can return `NOT_FOUND`, `INVALID_ARGUMENT`, and `PERMISSION_DENIED` errors.
/// Note - this resource's API doesn't support deletion. When deleted, the resource will persist
/// on Google Cloud even though it will be deleted from Pulumi state.
class OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha
    extends pulumi.CustomResource {
  /// Specifies cloud audit logging configuration for this policy.
  late final pulumi.Output<
    List<GoogleIamV1AuditConfigResponseBeyondcorpV1alpha>
  >
  auditConfigs;

  /// Associates a list of `members`, or principals, with a `role`. Optionally, may specify a `condition` that determines how and when the `bindings` are applied. Each of the `bindings` must contain at least one principal. The `bindings` in a `Policy` can refer to up to 1,500 principals; up to 250 of these principals can be Google groups. Each occurrence of a principal counts towards these limits. For example, if the `bindings` grant 50 different roles to `user:alice@example.com`, and not to any other principal, then you can add another 1,450 principals to the `bindings` in the `Policy`.
  late final pulumi.Output<List<GoogleIamV1BindingResponseBeyondcorpV1alpha>>
  bindings;
  late final pulumi.Output<String> browserDlpRuleId;

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a policy from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform policy updates in order to avoid race conditions: An `etag` is returned in the response to `getIamPolicy`, and systems are expected to put that etag in the request to `setIamPolicy` to ensure that their change will be applied to the same version of the policy. **Important:** If you use IAM Conditions, you must include the `etag` field whenever you call `setIamPolicy`. If you omit this field, then IAM allows you to overwrite a version `3` policy with a version `1` policy, and all of the conditions in the version `3` policy are lost.
  late final pulumi.Output<String> etag;
  late final pulumi.Output<String> organizationId;
  late final pulumi.Output<String> partnerTenantId;

  /// Specifies the format of the policy. Valid values are `0`, `1`, and `3`. Requests that specify an invalid value are rejected. Any operation that affects conditional role bindings must specify version `3`. This requirement applies to the following operations: * Getting a policy that includes a conditional role binding * Adding a conditional role binding to a policy * Changing a conditional role binding in a policy * Removing any role binding, with or without a condition, from a policy that includes conditions **Important:** If you use IAM Conditions, you must include the `etag` field whenever you call `setIamPolicy`. If you omit this field, then IAM allows you to overwrite a version `3` policy with a version `1` policy, and all of the conditions in the version `3` policy are lost. If a policy does not include any conditions, operations on that policy may specify any valid version or leave the field unset. To learn which resources support conditions in their IAM policies, see the [IAM documentation](https://cloud.google.com/iam/help/conditions/resource-policies).
  late final pulumi.Output<int> version;

  /// Creates a new [OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha]. {@macro pulumi_beyondcorp_v1alpha_organization_partner_tenant_browser_dlp_rule_iam_policy_beyondcorp_v1alpha_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha(
    String name, {
    OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alphaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:beyondcorp/v1alpha:OrganizationPartnerTenantBrowserDlpRuleIamPolicy',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'browserDlpRuleId',
             'organizationId',
             'partnerTenantId',
           ],
         ).merge(options),
       ) {
    auditConfigs =
        registerOutput<List<GoogleIamV1AuditConfigResponseBeyondcorpV1alpha>>(
          'auditConfigs',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleIamV1AuditConfigResponseBeyondcorpV1alpha.fromMap,
            ),
          ),
        );
    bindings =
        registerOutput<List<GoogleIamV1BindingResponseBeyondcorpV1alpha>>(
          'bindings',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleIamV1BindingResponseBeyondcorpV1alpha.fromMap,
            ),
          ),
        );
    browserDlpRuleId = registerOutput<String>('browserDlpRuleId');
    etag = registerOutput<String>('etag');
    organizationId = registerOutput<String>('organizationId');
    partnerTenantId = registerOutput<String>('partnerTenantId');
    version = registerOutput<int>('version');
  }

  /// Creates a typed reference to an existing [OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha] resource.
  OrganizationPartnerTenantBrowserDlpRuleIamPolicyBeyondcorpV1alpha.reference(
    String urn,
  ) : super(
        'google-native:beyondcorp/v1alpha:OrganizationPartnerTenantBrowserDlpRuleIamPolicy',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    auditConfigs =
        registerOutput<List<GoogleIamV1AuditConfigResponseBeyondcorpV1alpha>>(
          'auditConfigs',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleIamV1AuditConfigResponseBeyondcorpV1alpha.fromMap,
            ),
          ),
        );
    bindings =
        registerOutput<List<GoogleIamV1BindingResponseBeyondcorpV1alpha>>(
          'bindings',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              GoogleIamV1BindingResponseBeyondcorpV1alpha.fromMap,
            ),
          ),
        );
    browserDlpRuleId = registerOutput<String>('browserDlpRuleId');
    etag = registerOutput<String>('etag');
    organizationId = registerOutput<String>('organizationId');
    partnerTenantId = registerOutput<String>('partnerTenantId');
    version = registerOutput<int>('version');
  }
}
