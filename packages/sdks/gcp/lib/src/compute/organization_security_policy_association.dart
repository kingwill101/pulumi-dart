import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_association_args.dart';
import 'organization_security_policy_association_state.dart';

/// An association for the OrganizationSecurityPolicy.
///
///
/// To get more information about OrganizationSecurityPolicyAssociation, see:
///
/// * [API documentation](https://cloud.google.com/compute/docs/reference/rest/v1/organizationSecurityPolicies/addAssociation)
/// * How-to Guides
/// * [Associating a policy with the organization or folder](https://cloud.google.com/vpc/docs/using-firewall-policies#associate)
///
///
/// ## Example Usage
///
/// ### Organization Security Policy Association Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const securityPolicyTarget = new gcp.organizations.Folder("security_policy_target", {
///     displayName: "tf-test-secpol",
///     parent: "organizations/123456789",
///     deletionProtection: false,
/// });
/// const policy = new gcp.compute.OrganizationSecurityPolicy("policy", {
///     displayName: "tf-test",
///     parent: securityPolicyTarget.name,
///     type: "CLOUD_ARMOR",
/// });
/// const policyOrganizationSecurityPolicyAssociation = new gcp.compute.OrganizationSecurityPolicyAssociation("policy", {
///     name: "tf-test",
///     attachmentId: policy.parent,
///     policyId: policy.id,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// security_policy_target = gcp.organizations.Folder("security_policy_target",
///     display_name="tf-test-secpol",
///     parent="organizations/123456789",
///     deletion_protection=False)
/// policy = gcp.compute.OrganizationSecurityPolicy("policy",
///     display_name="tf-test",
///     parent=security_policy_target.name,
///     type="CLOUD_ARMOR")
/// policy_organization_security_policy_association = gcp.compute.OrganizationSecurityPolicyAssociation("policy",
///     name="tf-test",
///     attachment_id=policy.parent,
///     policy_id=policy.id)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var securityPolicyTarget = new Gcp.Organizations.Folder("security_policy_target", new()
///     {
///         DisplayName = "tf-test-secpol",
///         Parent = "organizations/123456789",
///         DeletionProtection = false,
///     });
///
///     var policy = new Gcp.Compute.OrganizationSecurityPolicy("policy", new()
///     {
///         DisplayName = "tf-test",
///         Parent = securityPolicyTarget.Name,
///         Type = "CLOUD_ARMOR",
///     });
///
///     var policyOrganizationSecurityPolicyAssociation = new Gcp.Compute.OrganizationSecurityPolicyAssociation("policy", new()
///     {
///         Name = "tf-test",
///         AttachmentId = policy.Parent,
///         PolicyId = policy.Id,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/compute"
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/organizations"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		securityPolicyTarget, err := organizations.NewFolder(ctx, "security_policy_target", &organizations.FolderArgs{
/// 			DisplayName:        pulumi.String("tf-test-secpol"),
/// 			Parent:             pulumi.String("organizations/123456789"),
/// 			DeletionProtection: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		policy, err := compute.NewOrganizationSecurityPolicy(ctx, "policy", &compute.OrganizationSecurityPolicyArgs{
/// 			DisplayName: pulumi.String("tf-test"),
/// 			Parent:      securityPolicyTarget.Name,
/// 			Type:        pulumi.String("CLOUD_ARMOR"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewOrganizationSecurityPolicyAssociation(ctx, "policy", &compute.OrganizationSecurityPolicyAssociationArgs{
/// 			Name:         pulumi.String("tf-test"),
/// 			AttachmentId: policy.Parent,
/// 			PolicyId:     policy.ID(),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     gcp = {
///       source = "pulumi/gcp"
///     }
///   }
/// }
///
/// resource "gcp_organizations_folder" "security_policy_target" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   display_name        = "tf-test-secpol"
///   parent              = "organizations/123456789"
///   deletion_protection = false
/// }
/// resource "gcp_compute_organization_security_policy" "policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   display_name = "tf-test"
///   parent       = gcp_organizations_folder.security_policy_target.name
///   type         = "CLOUD_ARMOR"
/// }
/// resource "gcp_compute_organization_security_policy_association" "policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name          = "tf-test"
///   attachment_id = gcp_compute_organization_security_policy.policy.parent
///   policy_id     = gcp_compute_organization_security_policy.policy.id
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.organizations.Folder;
/// import com.pulumi.gcp.organizations.FolderArgs;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicy;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyArgs;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyAssociation;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyAssociationArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var securityPolicyTarget = new Folder("securityPolicyTarget", FolderArgs.builder()
///             .displayName("tf-test-secpol")
///             .parent("organizations/123456789")
///             .deletionProtection(false)
///             .build());
///
///         var policy = new OrganizationSecurityPolicy("policy", OrganizationSecurityPolicyArgs.builder()
///             .displayName("tf-test")
///             .parent(securityPolicyTarget.name())
///             .type("CLOUD_ARMOR")
///             .build());
///
///         var policyOrganizationSecurityPolicyAssociation = new OrganizationSecurityPolicyAssociation("policyOrganizationSecurityPolicyAssociation", OrganizationSecurityPolicyAssociationArgs.builder()
///             .name("tf-test")
///             .attachmentId(policy.parent())
///             .policyId(policy.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   securityPolicyTarget:
///     type: gcp:organizations:Folder
///     name: security_policy_target
///     properties:
///       displayName: tf-test-secpol
///       parent: organizations/123456789
///       deletionProtection: false
///   policy:
///     type: gcp:compute:OrganizationSecurityPolicy
///     properties:
///       displayName: tf-test
///       parent: ${securityPolicyTarget.name}
///       type: CLOUD_ARMOR
///   policyOrganizationSecurityPolicyAssociation:
///     type: gcp:compute:OrganizationSecurityPolicyAssociation
///     name: policy
///     properties:
///       name: tf-test
///       attachmentId: ${policy.parent}
///       policyId: ${policy.id}
/// ```
///
///
/// ### Organization Security Policy Association Excluded
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const securityPolicyTarget = new gcp.organizations.Folder("security_policy_target", {
///     displayName: "tf-test-secpol-_74391",
///     parent: "organizations/123456789",
///     deletionProtection: false,
/// });
/// const policy = new gcp.compute.OrganizationSecurityPolicy("policy", {
///     shortName: "tf-test_16511",
///     parent: securityPolicyTarget.name,
///     type: "CLOUD_ARMOR",
/// });
/// const policyOrganizationSecurityPolicyAssociation = new gcp.compute.OrganizationSecurityPolicyAssociation("policy", {
///     name: "tf-test",
///     attachmentId: "organizations/123456789",
///     policyId: policy.id,
///     excludedProjects: [
///         "projects/2000000002",
///         "projects/3000000003",
///     ],
///     excludedFolders: [
///         "folders/4000000004",
///         "folders/5000000005",
///     ],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// security_policy_target = gcp.organizations.Folder("security_policy_target",
///     display_name="tf-test-secpol-_74391",
///     parent="organizations/123456789",
///     deletion_protection=False)
/// policy = gcp.compute.OrganizationSecurityPolicy("policy",
///     short_name="tf-test_16511",
///     parent=security_policy_target.name,
///     type="CLOUD_ARMOR")
/// policy_organization_security_policy_association = gcp.compute.OrganizationSecurityPolicyAssociation("policy",
///     name="tf-test",
///     attachment_id="organizations/123456789",
///     policy_id=policy.id,
///     excluded_projects=[
///         "projects/2000000002",
///         "projects/3000000003",
///     ],
///     excluded_folders=[
///         "folders/4000000004",
///         "folders/5000000005",
///     ])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var securityPolicyTarget = new Gcp.Organizations.Folder("security_policy_target", new()
///     {
///         DisplayName = "tf-test-secpol-_74391",
///         Parent = "organizations/123456789",
///         DeletionProtection = false,
///     });
///
///     var policy = new Gcp.Compute.OrganizationSecurityPolicy("policy", new()
///     {
///         ShortName = "tf-test_16511",
///         Parent = securityPolicyTarget.Name,
///         Type = "CLOUD_ARMOR",
///     });
///
///     var policyOrganizationSecurityPolicyAssociation = new Gcp.Compute.OrganizationSecurityPolicyAssociation("policy", new()
///     {
///         Name = "tf-test",
///         AttachmentId = "organizations/123456789",
///         PolicyId = policy.Id,
///         ExcludedProjects = new[]
///         {
///             "projects/2000000002",
///             "projects/3000000003",
///         },
///         ExcludedFolders = new[]
///         {
///             "folders/4000000004",
///             "folders/5000000005",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/compute"
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/organizations"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		securityPolicyTarget, err := organizations.NewFolder(ctx, "security_policy_target", &organizations.FolderArgs{
/// 			DisplayName:        pulumi.String("tf-test-secpol-_74391"),
/// 			Parent:             pulumi.String("organizations/123456789"),
/// 			DeletionProtection: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		policy, err := compute.NewOrganizationSecurityPolicy(ctx, "policy", &compute.OrganizationSecurityPolicyArgs{
/// 			ShortName: pulumi.String("tf-test_16511"),
/// 			Parent:    securityPolicyTarget.Name,
/// 			Type:      pulumi.String("CLOUD_ARMOR"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewOrganizationSecurityPolicyAssociation(ctx, "policy", &compute.OrganizationSecurityPolicyAssociationArgs{
/// 			Name:         pulumi.String("tf-test"),
/// 			AttachmentId: pulumi.String("organizations/123456789"),
/// 			PolicyId:     policy.ID(),
/// 			ExcludedProjects: pulumi.StringArray{
/// 				pulumi.String("projects/2000000002"),
/// 				pulumi.String("projects/3000000003"),
/// 			},
/// 			ExcludedFolders: pulumi.StringArray{
/// 				pulumi.String("folders/4000000004"),
/// 				pulumi.String("folders/5000000005"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     gcp = {
///       source = "pulumi/gcp"
///     }
///   }
/// }
///
/// resource "gcp_organizations_folder" "security_policy_target" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   display_name        = "tf-test-secpol-_74391"
///   parent              = "organizations/123456789"
///   deletion_protection = false
/// }
/// resource "gcp_compute_organization_security_policy" "policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   short_name = "tf-test_16511"
///   parent     = gcp_organizations_folder.security_policy_target.name
///   type       = "CLOUD_ARMOR"
/// }
/// resource "gcp_compute_organization_security_policy_association" "policy" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name              = "tf-test"
///   attachment_id     = "organizations/123456789"
///   policy_id         = gcp_compute_organization_security_policy.policy.id
///   excluded_projects = ["projects/2000000002", "projects/3000000003"]
///   excluded_folders  = ["folders/4000000004", "folders/5000000005"]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.organizations.Folder;
/// import com.pulumi.gcp.organizations.FolderArgs;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicy;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyArgs;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyAssociation;
/// import com.pulumi.gcp.compute.OrganizationSecurityPolicyAssociationArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var securityPolicyTarget = new Folder("securityPolicyTarget", FolderArgs.builder()
///             .displayName("tf-test-secpol-_74391")
///             .parent("organizations/123456789")
///             .deletionProtection(false)
///             .build());
///
///         var policy = new OrganizationSecurityPolicy("policy", OrganizationSecurityPolicyArgs.builder()
///             .shortName("tf-test_16511")
///             .parent(securityPolicyTarget.name())
///             .type("CLOUD_ARMOR")
///             .build());
///
///         var policyOrganizationSecurityPolicyAssociation = new OrganizationSecurityPolicyAssociation("policyOrganizationSecurityPolicyAssociation", OrganizationSecurityPolicyAssociationArgs.builder()
///             .name("tf-test")
///             .attachmentId("organizations/123456789")
///             .policyId(policy.id())
///             .excludedProjects(
///                 "projects/2000000002",
///                 "projects/3000000003")
///             .excludedFolders(
///                 "folders/4000000004",
///                 "folders/5000000005")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   securityPolicyTarget:
///     type: gcp:organizations:Folder
///     name: security_policy_target
///     properties:
///       displayName: tf-test-secpol-_74391
///       parent: organizations/123456789
///       deletionProtection: false
///   policy:
///     type: gcp:compute:OrganizationSecurityPolicy
///     properties:
///       shortName: tf-test_16511
///       parent: ${securityPolicyTarget.name}
///       type: CLOUD_ARMOR
///   policyOrganizationSecurityPolicyAssociation:
///     type: gcp:compute:OrganizationSecurityPolicyAssociation
///     name: policy
///     properties:
///       name: tf-test
///       attachmentId: organizations/123456789
///       policyId: ${policy.id}
///       excludedProjects:
///         - projects/2000000002
///         - projects/3000000003
///       excludedFolders:
///         - folders/4000000004
///         - folders/5000000005
/// ```
///
///
/// ## Import
///
/// OrganizationSecurityPolicyAssociation can be imported using any of these accepted formats:
///
/// * `{{policy_id}}/association/{{name}}`
///
///
/// When using the `pulumi import` command, OrganizationSecurityPolicyAssociation can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:compute/organizationSecurityPolicyAssociation:OrganizationSecurityPolicyAssociation default {{policy_id}}/association/{{name}}
/// ```
class OrganizationSecurityPolicyAssociation extends pulumi.CustomResource {
  /// The resource that the security policy is attached to.
  late final pulumi.Output<String> attachmentId;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// The display name of the security policy of the association.
  late final pulumi.Output<String> displayName;

  /// A list of folders to exclude from the security policy.
  late final pulumi.Output<List<String>?> excludedFolders;

  /// A list of projects to exclude from the security policy.
  late final pulumi.Output<List<String>?> excludedProjects;

  /// The name for an association.
  late final pulumi.Output<String> name;

  /// The security policy ID of the association.
  late final pulumi.Output<String> policyId;

  /// Creates a new [OrganizationSecurityPolicyAssociation].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [OrganizationSecurityPolicyAssociation]. {@macro pulumi_compute_organization_security_policy_association_organization_security_policy_association_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  OrganizationSecurityPolicyAssociation(
    String name, {
    OrganizationSecurityPolicyAssociationArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:compute/organizationSecurityPolicyAssociation:OrganizationSecurityPolicyAssociation',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
       ) {
    attachmentId = registerOutput<String>('attachmentId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String>('displayName');
    excludedFolders = registerOutput<List<String>?>(
      'excludedFolders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    excludedProjects = registerOutput<List<String>?>(
      'excludedProjects',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    policyId = registerOutput<String>('policyId');
  }

  /// Gets an existing [OrganizationSecurityPolicyAssociation] resource's state with the given [name] and [id].
  static OrganizationSecurityPolicyAssociation get(
    String name,
    pulumi.Input<String> id, {
    OrganizationSecurityPolicyAssociationState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return OrganizationSecurityPolicyAssociation._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  OrganizationSecurityPolicyAssociation._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:compute/organizationSecurityPolicyAssociation:OrganizationSecurityPolicyAssociation',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    attachmentId = registerOutput<String>('attachmentId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String>('displayName');
    excludedFolders = registerOutput<List<String>?>(
      'excludedFolders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    excludedProjects = registerOutput<List<String>?>(
      'excludedProjects',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    policyId = registerOutput<String>('policyId');
  }

  /// Creates a typed reference to an existing [OrganizationSecurityPolicyAssociation] resource.
  OrganizationSecurityPolicyAssociation.reference(String urn)
    : super(
        'gcp:compute/organizationSecurityPolicyAssociation:OrganizationSecurityPolicyAssociation',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    attachmentId = registerOutput<String>('attachmentId');
    deletionPolicy = registerOutput<String>('deletionPolicy');
    displayName = registerOutput<String>('displayName');
    excludedFolders = registerOutput<List<String>?>(
      'excludedFolders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    excludedProjects = registerOutput<List<String>?>(
      'excludedProjects',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    policyId = registerOutput<String>('policyId');
  }
}
