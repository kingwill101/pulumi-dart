import 'package:pulumi/pulumi.dart' as pulumi;

import 'nsp_access_rule_args.dart';
import 'perimeter_based_access_rule_response.dart';
import 'subscription_id_response.dart';

/// The NSP access rule resource
///
/// Uses Azure REST API version 2023-08-01-preview. In version 2.x of the Azure Native provider, it used API version 2021-02-01-preview.
///
/// Other available API versions: 2021-02-01-preview, 2023-07-01-preview. These can be accessed by generating a local SDK package using the CLI command `pulumi package add azure-native network [ApiVersion]`. See the [version guide](../../../version-guide/#accessing-any-api-version-via-local-packages) for details.
///
/// {{% examples %}}
/// ## Example Usage
/// {{% example %}}
/// ### NspAccessRulePut
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using AzureNative = Pulumi.AzureNative;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var nspAccessRule = new AzureNative.Network.NspAccessRule("nspAccessRule", new()
///     {
///         AccessRuleName = "accessRule1",
///         AddressPrefixes = new[]
///         {
///             "10.11.0.0/16",
///             "10.10.1.0/24",
///         },
///         Direction = AzureNative.Network.AccessRuleDirection.Inbound,
///         NetworkSecurityPerimeterName = "nsp1",
///         ProfileName = "profile1",
///         ResourceGroupName = "rg1",
///     });
///
/// });
///
///
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	network "github.com/pulumi/pulumi-azure-native-sdk/network/v3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := network.NewNspAccessRule(ctx, "nspAccessRule", &network.NspAccessRuleArgs{
/// 			AccessRuleName: pulumi.String("accessRule1"),
/// 			AddressPrefixes: pulumi.StringArray{
/// 				pulumi.String("10.11.0.0/16"),
/// 				pulumi.String("10.10.1.0/24"),
/// 			},
/// 			Direction:                    pulumi.String(network.AccessRuleDirectionInbound),
/// 			NetworkSecurityPerimeterName: pulumi.String("nsp1"),
/// 			ProfileName:                  pulumi.String("profile1"),
/// 			ResourceGroupName:            pulumi.String("rg1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
///
/// ```
///
/// ```hcl
/// terraform {
///   required_providers {
///     azure-native = {
///       source = "pulumi/azure-native"
///     }
///   }
/// }
///
/// resource "azure-native_network_nsp_access_rule" "nspAccessRule" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   access_rule_name                = "accessRule1"
///   address_prefixes                = ["10.11.0.0/16", "10.10.1.0/24"]
///   direction                       = "Inbound"
///   network_security_perimeter_name = "nsp1"
///   profile_name                    = "profile1"
///   resource_group_name             = "rg1"
/// }
///
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azurenative.network.NspAccessRule;
/// import com.pulumi.azurenative.network.NspAccessRuleArgs;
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
///         var nspAccessRule = new NspAccessRule("nspAccessRule", NspAccessRuleArgs.builder()
///             .accessRuleName("accessRule1")
///             .addressPrefixes(
///                 "10.11.0.0/16",
///                 "10.10.1.0/24")
///             .direction("Inbound")
///             .networkSecurityPerimeterName("nsp1")
///             .profileName("profile1")
///             .resourceGroupName("rg1")
///             .build());
///
///     }
/// }
///
/// ```
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure_native from "@pulumi/azure-native";
///
/// const nspAccessRule = new azure_native.network.NspAccessRule("nspAccessRule", {
///     accessRuleName: "accessRule1",
///     addressPrefixes: [
///         "10.11.0.0/16",
///         "10.10.1.0/24",
///     ],
///     direction: azure_native.network.AccessRuleDirection.Inbound,
///     networkSecurityPerimeterName: "nsp1",
///     profileName: "profile1",
///     resourceGroupName: "rg1",
/// });
///
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_azure_native as azure_native
///
/// nsp_access_rule = azure_native.network.NspAccessRule("nspAccessRule",
///     access_rule_name="accessRule1",
///     address_prefixes=[
///         "10.11.0.0/16",
///         "10.10.1.0/24",
///     ],
///     direction=azure_native.network.AccessRuleDirection.INBOUND,
///     network_security_perimeter_name="nsp1",
///     profile_name="profile1",
///     resource_group_name="rg1")
///
/// ```
///
/// ```yaml
/// resources:
///   nspAccessRule:
///     type: azure-native:network:NspAccessRule
///     properties:
///       accessRuleName: accessRule1
///       addressPrefixes:
///         - 10.11.0.0/16
///         - 10.10.1.0/24
///       direction: Inbound
///       networkSecurityPerimeterName: nsp1
///       profileName: profile1
///       resourceGroupName: rg1
///
/// ```
///
/// {{% /example %}}
/// {{% /examples %}}
///
/// ## Import
///
/// An existing resource can be imported using its type token, name, and identifier, e.g.
///
/// ```sh
/// $ pulumi import azure-native:network:NspAccessRule accessRule1 /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Network/networkSecurityPerimeters/{networkSecurityPerimeterName}/profiles/{profileName}/accessRules/{accessRuleName}
/// ```
class NspAccessRule extends pulumi.CustomResource {
  /// Inbound address prefixes (IPv4/IPv6)
  late final pulumi.Output<List<String>?> addressPrefixes;

  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;

  /// Direction that specifies whether the access rules is inbound/outbound.
  late final pulumi.Output<String?> direction;

  /// Outbound rules email address format.
  late final pulumi.Output<List<String>?> emailAddresses;

  /// Outbound rules fully qualified domain name format.
  late final pulumi.Output<List<String>?> fullyQualifiedDomainNames;

  /// Resource location.
  late final pulumi.Output<String?> location;

  /// Resource name.
  late final pulumi.Output<String> name;

  /// Rule specified by the perimeter id.
  late final pulumi.Output<List<PerimeterBasedAccessRuleResponse>>
  networkSecurityPerimeters;

  /// Outbound rules phone number format.
  late final pulumi.Output<List<String>?> phoneNumbers;

  /// The provisioning state of the scope assignment resource.
  late final pulumi.Output<String> provisioningState;

  /// Inbound rules service tag names.
  late final pulumi.Output<List<String>?> serviceTags;

  /// List of subscription ids
  late final pulumi.Output<List<SubscriptionIdResponse>?> subscriptions;

  /// Resource tags.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Resource type.
  late final pulumi.Output<String> type;

  /// Creates a new [NspAccessRule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [NspAccessRule]. {@macro pulumi_network_nsp_access_rule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  NspAccessRule(
    String name, {
    NspAccessRuleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:network:NspAccessRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    addressPrefixes = registerOutput<List<String>?>(
      'addressPrefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    direction = registerOutput<String?>('direction');
    emailAddresses = registerOutput<List<String>?>(
      'emailAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    fullyQualifiedDomainNames = registerOutput<List<String>?>(
      'fullyQualifiedDomainNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String?>('location');
    this.name = registerOutput<String>('name');
    networkSecurityPerimeters =
        registerOutput<List<PerimeterBasedAccessRuleResponse>>(
          'networkSecurityPerimeters',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              PerimeterBasedAccessRuleResponse.fromMap,
            ),
          ),
        );
    phoneNumbers = registerOutput<List<String>?>(
      'phoneNumbers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    provisioningState = registerOutput<String>('provisioningState');
    serviceTags = registerOutput<List<String>?>(
      'serviceTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    subscriptions = registerOutput<List<SubscriptionIdResponse>?>(
      'subscriptions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, SubscriptionIdResponse.fromMap),
      ),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [NspAccessRule] resource.
  NspAccessRule.reference(String urn)
    : super(
        'azure-native:network:NspAccessRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    addressPrefixes = registerOutput<List<String>?>(
      'addressPrefixes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    azureApiVersion = registerOutput<String>('azureApiVersion');
    direction = registerOutput<String?>('direction');
    emailAddresses = registerOutput<List<String>?>(
      'emailAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    fullyQualifiedDomainNames = registerOutput<List<String>?>(
      'fullyQualifiedDomainNames',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    location = registerOutput<String?>('location');
    name = registerOutput<String>('name');
    networkSecurityPerimeters =
        registerOutput<List<PerimeterBasedAccessRuleResponse>>(
          'networkSecurityPerimeters',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              PerimeterBasedAccessRuleResponse.fromMap,
            ),
          ),
        );
    phoneNumbers = registerOutput<List<String>?>(
      'phoneNumbers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    provisioningState = registerOutput<String>('provisioningState');
    serviceTags = registerOutput<List<String>?>(
      'serviceTags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    subscriptions = registerOutput<List<SubscriptionIdResponse>?>(
      'subscriptions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) =>
            pulumi.decodeObjectList(value, SubscriptionIdResponse.fromMap),
      ),
    );
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
  }
}
