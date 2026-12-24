import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_principal_args.dart';

/// A service principal is a member of a Pulumi Cloud organization that isn't a person. Automation acts as it instead of as a human member, so the automation doesn't depend on anyone's account, and holds only the access it needs. For example, a stack's deployments can run as a service principal: set `operationContext.servicePrincipal.login` on `DeploymentSettings`.
///
/// A service principal starts with no access, and never receives the organization's default role. Grant it organization-wide roles with `roleIds`, and access to individual stacks, environments and Insights accounts with `OrganizationMemberEntityAccess`.
///
/// Renaming the service principal or changing its roles updates it in place. Destroying it also deletes its access tokens. Pulumi Cloud refuses to delete a service principal while a stack's deployment settings run as it.
///
/// {{% examples %}}
/// ## Example Usage
///
/// {{% example %}}
/// ### A service principal with a role and entity access
///
/// The service principal holds the built-in Reader role across the organization, and can also open one environment. Its `login` output identifies it to other resources, such as `OrganizationMemberEntityAccess` and `DeploymentSettings`.
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as pulumiservice from "@pulumi/pulumiservice";
///
/// const readerRole = pulumiservice.getOrganizationRoleOutput({
///     organizationName: "my-org",
///     name: "Reader",
/// });
/// const deployer = new pulumiservice.ServicePrincipal("deployer", {
///     organizationName: "my-org",
///     name: "deployer",
///     roleIds: [readerRole.roleId],
/// });
/// const deployerEnvironmentAccess = new pulumiservice.OrganizationMemberEntityAccess("deployerEnvironmentAccess", {
///     organizationName: "my-org",
///     username: deployer.login,
///     entityType: "environment",
///     entityName: "my-project/deploy-config",
///     permission: "environment-open",
/// });
/// export const deployerLogin = deployer.login;
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_pulumiservice as pulumiservice
///
/// reader_role = pulumiservice.get_organization_role_output(organization_name="my-org",
///     name="Reader")
/// deployer = pulumiservice.ServicePrincipal("deployer",
///     organization_name="my-org",
///     name="deployer",
///     role_ids=[reader_role.role_id])
/// deployer_environment_access = pulumiservice.OrganizationMemberEntityAccess("deployerEnvironmentAccess",
///     organization_name="my-org",
///     username=deployer.login,
///     entity_type="environment",
///     entity_name="my-project/deploy-config",
///     permission="environment-open")
/// pulumi.export("deployerLogin", deployer.login)
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-pulumiservice/sdk/go/pulumiservice"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		readerRole := pulumiservice.GetOrganizationRoleOutput(ctx, pulumiservice.GetOrganizationRoleOutputArgs{
/// 			OrganizationName: pulumi.String("my-org"),
/// 			Name:             pulumi.String("Reader"),
/// 		}, nil)
/// 		deployer, err := pulumiservice.NewServicePrincipal(ctx, "deployer", &pulumiservice.ServicePrincipalArgs{
/// 			OrganizationName: pulumi.String("my-org"),
/// 			Name:             pulumi.String("deployer"),
/// 			RoleIds: pulumi.StringArray{
/// 				readerRole.RoleId(),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = pulumiservice.NewOrganizationMemberEntityAccess(ctx, "deployerEnvironmentAccess", &pulumiservice.OrganizationMemberEntityAccessArgs{
/// 			OrganizationName: pulumi.String("my-org"),
/// 			Username:         deployer.Login,
/// 			EntityType:       pulumi.String("environment"),
/// 			EntityName:       pulumi.String("my-project/deploy-config"),
/// 			Permission:       pulumi.String("environment-open"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		ctx.Export("deployerLogin", deployer.Login)
/// 		return nil
/// 	})
/// }
/// ```
///
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using PulumiService = Pulumi.PulumiService;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var readerRole = PulumiService.GetOrganizationRole.Invoke(new()
///     {
///         OrganizationName = "my-org",
///         Name = "Reader",
///     });
///
///     var deployer = new PulumiService.ServicePrincipal("deployer", new()
///     {
///         OrganizationName = "my-org",
///         Name = "deployer",
///         RoleIds = new[]
///         {
///             readerRole.Apply(getOrganizationRoleResult => getOrganizationRoleResult.RoleId),
///         },
///     });
///
///     var deployerEnvironmentAccess = new PulumiService.OrganizationMemberEntityAccess("deployerEnvironmentAccess", new()
///     {
///         OrganizationName = "my-org",
///         Username = deployer.Login,
///         EntityType = "environment",
///         EntityName = "my-project/deploy-config",
///         Permission = "environment-open",
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["deployerLogin"] = deployer.Login,
///     };
/// });
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.pulumiservice.PulumiserviceFunctions;
/// import com.pulumi.pulumiservice.inputs.GetOrganizationRoleArgs;
/// import com.pulumi.pulumiservice.ServicePrincipal;
/// import com.pulumi.pulumiservice.ServicePrincipalArgs;
/// import com.pulumi.pulumiservice.OrganizationMemberEntityAccess;
/// import com.pulumi.pulumiservice.OrganizationMemberEntityAccessArgs;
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
///         final var readerRole = PulumiserviceFunctions.getOrganizationRole(GetOrganizationRoleArgs.builder()
///             .organizationName("my-org")
///             .name("Reader")
///             .build());
///
///         var deployer = new ServicePrincipal("deployer", ServicePrincipalArgs.builder()
///             .organizationName("my-org")
///             .name("deployer")
///             .roleIds(readerRole.applyValue(_readerRole -> _readerRole.roleId()))
///             .build());
///
///         var deployerEnvironmentAccess = new OrganizationMemberEntityAccess("deployerEnvironmentAccess", OrganizationMemberEntityAccessArgs.builder()
///             .organizationName("my-org")
///             .username(deployer.login())
///             .entityType("environment")
///             .entityName("my-project/deploy-config")
///             .permission("environment-open")
///             .build());
///
///         ctx.export("deployerLogin", deployer.login());
///     }
/// }
/// ```
///
/// ```yaml
/// variables:
///   readerRole:
///     fn::invoke:
///       function: pulumiservice:getOrganizationRole
///       arguments:
///         organizationName: my-org
///         name: Reader
/// resources:
///   deployer:
///     type: pulumiservice:ServicePrincipal
///     properties:
///       organizationName: my-org
///       name: deployer
///       roleIds:
///         - ${readerRole.roleId}
///   deployerEnvironmentAccess:
///     type: pulumiservice:OrganizationMemberEntityAccess
///     properties:
///       organizationName: my-org
///       username: ${deployer.login}
///       entityType: environment
///       entityName: my-project/deploy-config
///       permission: environment-open
/// outputs:
///   deployerLogin: ${deployer.login}
/// ```
/// {{% /example %}}
/// {{% /examples %}}
///
/// ## Import
///
/// This resource can be imported using its `id`, which has the format `{organization}/{login}`, e.g.,
///
/// ```sh
///  $ pulumi import pulumiservice:index:ServicePrincipal my-service-principal my-org/service-principal:d333a711-4aa0-402f-be6d-72af9665fc37
/// ```
///
/// The Pulumi Cloud console doesn't show the service principal's login. List it with the [Pulumi Cloud REST API](https://www.pulumi.com/docs/reference/cloud-rest-api/):
///
/// ```sh
/// curl -s -H "Authorization: token $PULUMI_ACCESS_TOKEN" \
///   https://api.pulumi.com/api/orgs/my-org/members?type=service-principal | jq '.members[] | {name: .user.name, login: .user.githubLogin}'
/// ```
class ServicePrincipal extends pulumi.CustomResource {
  /// The service principal's login, such as `service-principal:d333a711-4aa0-402f-be6d-72af9665fc37`. It doesn't change when the service principal is renamed. Pass it as the `username` of `OrganizationMemberEntityAccess`, or as `operationContext.servicePrincipal.login` of `DeploymentSettings`.
  late final pulumi.Output<String> login;

  /// The service principal's display name, unique (ignoring case) among the organization's service principals. Up to 255 characters: ASCII letters, digits, spaces, hyphens, underscores and periods, starting with a letter or digit. Changing it renames the service principal in place.
  ///
  /// If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming).
  late final pulumi.Output<String> name;

  /// The organization's name.
  late final pulumi.Output<String> organizationName;

  /// The IDs of the organization-wide roles the service principal holds. Use `getOrganizationRole` to look up a role's ID by its name. Organizations with custom roles can assign any number of custom roles and the built-in Admin, Maintainer, Builder and Reader roles. Without custom roles, a service principal holds at most one of the Reader, Maintainer and Admin roles. Omit it, or leave it empty, for a service principal whose only access is its entity access.
  late final pulumi.Output<List<String>?> roleIds;

  /// Creates a new [ServicePrincipal].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ServicePrincipal]. {@macro pulumi_index_service_principal_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ServicePrincipal(
    String name, {
    ServicePrincipalArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'pulumiservice:index:ServicePrincipal',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(replaceOnChanges: ['organizationName'])
             .merge(options),
       ) {
    login = registerOutput<String>('login');
    this.name = registerOutput<String>('name');
    organizationName = registerOutput<String>('organizationName');
    roleIds = registerOutput<List<String>?>(
      'roleIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [ServicePrincipal] resource.
  ServicePrincipal.reference(String urn)
    : super(
        'pulumiservice:index:ServicePrincipal',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    login = registerOutput<String>('login');
    name = registerOutput<String>('name');
    organizationName = registerOutput<String>('organizationName');
    roleIds = registerOutput<List<String>?>(
      'roleIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
