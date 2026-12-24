import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_attachment_args.dart';
import 'interconnect_attachment_l2_forwarding.dart';
import 'interconnect_attachment_params.dart';
import 'interconnect_attachment_private_interconnect_info.dart';
import 'interconnect_attachment_state.dart';

/// Represents an InterconnectAttachment (VLAN attachment) resource. For more
/// information, see Creating VLAN Attachments.
///
///
/// To get more information about InterconnectAttachment, see:
///
/// * [API documentation](https://cloud.google.com/compute/docs/reference/rest/v1/interconnectAttachments)
/// * How-to Guides
/// * [Create a Interconnect attachment](https://cloud.google.com/network-connectivity/docs/interconnect/how-to/dedicated/creating-vlan-attachments)
///
///
/// ## Example Usage
///
/// ### Interconnect Attachment Basic
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const foobarNetwork = new gcp.compute.Network("foobar", {
///     name: "network-1",
///     autoCreateSubnetworks: false,
/// });
/// const foobar = new gcp.compute.Router("foobar", {
///     name: "router-1",
///     network: foobarNetwork.name,
///     bgp: {
///         asn: 16550,
///     },
/// });
/// const onPrem = new gcp.compute.InterconnectAttachment("on_prem", {
///     name: "on-prem-attachment",
///     edgeAvailabilityDomain: "AVAILABILITY_DOMAIN_1",
///     type: "PARTNER",
///     router: foobar.id,
///     mtu: "1500",
///     labels: {
///         mykey: "myvalue",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// foobar_network = gcp.compute.Network("foobar",
///     name="network-1",
///     auto_create_subnetworks=False)
/// foobar = gcp.compute.Router("foobar",
///     name="router-1",
///     network=foobar_network.name,
///     bgp={
///         "asn": 16550,
///     })
/// on_prem = gcp.compute.InterconnectAttachment("on_prem",
///     name="on-prem-attachment",
///     edge_availability_domain="AVAILABILITY_DOMAIN_1",
///     type="PARTNER",
///     router=foobar.id,
///     mtu="1500",
///     labels={
///         "mykey": "myvalue",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var foobarNetwork = new Gcp.Compute.Network("foobar", new()
///     {
///         Name = "network-1",
///         AutoCreateSubnetworks = false,
///     });
///
///     var foobar = new Gcp.Compute.Router("foobar", new()
///     {
///         Name = "router-1",
///         Network = foobarNetwork.Name,
///         Bgp = new Gcp.Compute.Inputs.RouterBgpArgs
///         {
///             Asn = 16550,
///         },
///     });
///
///     var onPrem = new Gcp.Compute.InterconnectAttachment("on_prem", new()
///     {
///         Name = "on-prem-attachment",
///         EdgeAvailabilityDomain = "AVAILABILITY_DOMAIN_1",
///         Type = "PARTNER",
///         Router = foobar.Id,
///         Mtu = "1500",
///         Labels =
///         {
///             { "mykey", "myvalue" },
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
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		foobarNetwork, err := compute.NewNetwork(ctx, "foobar", &compute.NetworkArgs{
/// 			Name:                  pulumi.String("network-1"),
/// 			AutoCreateSubnetworks: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		foobar, err := compute.NewRouter(ctx, "foobar", &compute.RouterArgs{
/// 			Name:    pulumi.String("router-1"),
/// 			Network: foobarNetwork.Name,
/// 			Bgp: &compute.RouterBgpArgs{
/// 				Asn: pulumi.Int(16550),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewInterconnectAttachment(ctx, "on_prem", &compute.InterconnectAttachmentArgs{
/// 			Name:                   pulumi.String("on-prem-attachment"),
/// 			EdgeAvailabilityDomain: pulumi.String("AVAILABILITY_DOMAIN_1"),
/// 			Type:                   pulumi.String("PARTNER"),
/// 			Router:                 foobar.ID(),
/// 			Mtu:                    pulumi.String("1500"),
/// 			Labels: pulumi.StringMap{
/// 				"mykey": pulumi.String("myvalue"),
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
/// resource "gcp_compute_interconnect_attachment" "on_prem" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                     = "on-prem-attachment"
///   edge_availability_domain = "AVAILABILITY_DOMAIN_1"
///   type                     = "PARTNER"
///   router                   = gcp_compute_router.foobar.id
///   mtu                      = 1500
///   labels = {
///     "mykey" = "myvalue"
///   }
/// }
/// resource "gcp_compute_router" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name    = "router-1"
///   network = gcp_compute_network.foobar.name
///   bgp = {
///     asn = 16550
///   }
/// }
/// resource "gcp_compute_network" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                    = "network-1"
///   auto_create_subnetworks = false
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.compute.Network;
/// import com.pulumi.gcp.compute.NetworkArgs;
/// import com.pulumi.gcp.compute.Router;
/// import com.pulumi.gcp.compute.RouterArgs;
/// import com.pulumi.gcp.compute.inputs.RouterBgpArgs;
/// import com.pulumi.gcp.compute.InterconnectAttachment;
/// import com.pulumi.gcp.compute.InterconnectAttachmentArgs;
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
///         var foobarNetwork = new Network("foobarNetwork", NetworkArgs.builder()
///             .name("network-1")
///             .autoCreateSubnetworks(false)
///             .build());
///
///         var foobar = new Router("foobar", RouterArgs.builder()
///             .name("router-1")
///             .network(foobarNetwork.name())
///             .bgp(RouterBgpArgs.builder()
///                 .asn(16550)
///                 .build())
///             .build());
///
///         var onPrem = new InterconnectAttachment("onPrem", InterconnectAttachmentArgs.builder()
///             .name("on-prem-attachment")
///             .edgeAvailabilityDomain("AVAILABILITY_DOMAIN_1")
///             .type("PARTNER")
///             .router(foobar.id())
///             .mtu("1500")
///             .labels(Map.of("mykey", "myvalue"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   onPrem:
///     type: gcp:compute:InterconnectAttachment
///     name: on_prem
///     properties:
///       name: on-prem-attachment
///       edgeAvailabilityDomain: AVAILABILITY_DOMAIN_1
///       type: PARTNER
///       router: ${foobar.id}
///       mtu: 1500
///       labels:
///         mykey: myvalue
///   foobar:
///     type: gcp:compute:Router
///     properties:
///       name: router-1
///       network: ${foobarNetwork.name}
///       bgp:
///         asn: 16550
///   foobarNetwork:
///     type: gcp:compute:Network
///     name: foobar
///     properties:
///       name: network-1
///       autoCreateSubnetworks: false
/// ```
///
///
/// ### Compute Interconnect Attachment Ipsec Encryption
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const network = new gcp.compute.Network("network", {
///     name: "test-network",
///     autoCreateSubnetworks: false,
/// });
/// const address = new gcp.compute.Address("address", {
///     name: "test-address",
///     addressType: "INTERNAL",
///     purpose: "IPSEC_INTERCONNECT",
///     address: "192.168.1.0",
///     prefixLength: 29,
///     network: network.selfLink,
/// });
/// const router = new gcp.compute.Router("router", {
///     name: "test-router",
///     network: network.name,
///     encryptedInterconnectRouter: true,
///     bgp: {
///         asn: 16550,
///     },
/// });
/// const ipsec_encrypted_interconnect_attachment = new gcp.compute.InterconnectAttachment("ipsec-encrypted-interconnect-attachment", {
///     name: "test-interconnect-attachment",
///     edgeAvailabilityDomain: "AVAILABILITY_DOMAIN_1",
///     type: "PARTNER",
///     router: router.id,
///     encryption: "IPSEC",
///     ipsecInternalAddresses: [address.selfLink],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// network = gcp.compute.Network("network",
///     name="test-network",
///     auto_create_subnetworks=False)
/// address = gcp.compute.Address("address",
///     name="test-address",
///     address_type="INTERNAL",
///     purpose="IPSEC_INTERCONNECT",
///     address="192.168.1.0",
///     prefix_length=29,
///     network=network.self_link)
/// router = gcp.compute.Router("router",
///     name="test-router",
///     network=network.name,
///     encrypted_interconnect_router=True,
///     bgp={
///         "asn": 16550,
///     })
/// ipsec_encrypted_interconnect_attachment = gcp.compute.InterconnectAttachment("ipsec-encrypted-interconnect-attachment",
///     name="test-interconnect-attachment",
///     edge_availability_domain="AVAILABILITY_DOMAIN_1",
///     type="PARTNER",
///     router=router.id,
///     encryption="IPSEC",
///     ipsec_internal_addresses=[address.self_link])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var network = new Gcp.Compute.Network("network", new()
///     {
///         Name = "test-network",
///         AutoCreateSubnetworks = false,
///     });
///
///     var address = new Gcp.Compute.Address("address", new()
///     {
///         Name = "test-address",
///         AddressType = "INTERNAL",
///         Purpose = "IPSEC_INTERCONNECT",
///         IPAddress = "192.168.1.0",
///         PrefixLength = 29,
///         Network = network.SelfLink,
///     });
///
///     var router = new Gcp.Compute.Router("router", new()
///     {
///         Name = "test-router",
///         Network = network.Name,
///         EncryptedInterconnectRouter = true,
///         Bgp = new Gcp.Compute.Inputs.RouterBgpArgs
///         {
///             Asn = 16550,
///         },
///     });
///
///     var ipsec_encrypted_interconnect_attachment = new Gcp.Compute.InterconnectAttachment("ipsec-encrypted-interconnect-attachment", new()
///     {
///         Name = "test-interconnect-attachment",
///         EdgeAvailabilityDomain = "AVAILABILITY_DOMAIN_1",
///         Type = "PARTNER",
///         Router = router.Id,
///         Encryption = "IPSEC",
///         IpsecInternalAddresses = new[]
///         {
///             address.SelfLink,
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
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		network, err := compute.NewNetwork(ctx, "network", &compute.NetworkArgs{
/// 			Name:                  pulumi.String("test-network"),
/// 			AutoCreateSubnetworks: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		address, err := compute.NewAddress(ctx, "address", &compute.AddressArgs{
/// 			Name:         pulumi.String("test-address"),
/// 			AddressType:  pulumi.String("INTERNAL"),
/// 			Purpose:      pulumi.String("IPSEC_INTERCONNECT"),
/// 			Address:      pulumi.String("192.168.1.0"),
/// 			PrefixLength: pulumi.Int(29),
/// 			Network:      network.SelfLink,
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		router, err := compute.NewRouter(ctx, "router", &compute.RouterArgs{
/// 			Name:                        pulumi.String("test-router"),
/// 			Network:                     network.Name,
/// 			EncryptedInterconnectRouter: pulumi.Bool(true),
/// 			Bgp: &compute.RouterBgpArgs{
/// 				Asn: pulumi.Int(16550),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewInterconnectAttachment(ctx, "ipsec-encrypted-interconnect-attachment", &compute.InterconnectAttachmentArgs{
/// 			Name:                   pulumi.String("test-interconnect-attachment"),
/// 			EdgeAvailabilityDomain: pulumi.String("AVAILABILITY_DOMAIN_1"),
/// 			Type:                   pulumi.String("PARTNER"),
/// 			Router:                 router.ID(),
/// 			Encryption:             pulumi.String("IPSEC"),
/// 			IpsecInternalAddresses: pulumi.StringArray{
/// 				address.SelfLink,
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
/// resource "gcp_compute_interconnect_attachment" "ipsec-encrypted-interconnect-attachment" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                     = "test-interconnect-attachment"
///   edge_availability_domain = "AVAILABILITY_DOMAIN_1"
///   type                     = "PARTNER"
///   router                   = gcp_compute_router.router.id
///   encryption               = "IPSEC"
///   ipsec_internal_addresses = [gcp_compute_address.address.self_link]
/// }
/// resource "gcp_compute_address" "address" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name          = "test-address"
///   address_type  = "INTERNAL"
///   purpose       = "IPSEC_INTERCONNECT"
///   address       = "192.168.1.0"
///   prefix_length = 29
///   network       = gcp_compute_network.network.self_link
/// }
/// resource "gcp_compute_router" "router" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                          = "test-router"
///   network                       = gcp_compute_network.network.name
///   encrypted_interconnect_router = true
///   bgp = {
///     asn = 16550
///   }
/// }
/// resource "gcp_compute_network" "network" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                    = "test-network"
///   auto_create_subnetworks = false
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.compute.Network;
/// import com.pulumi.gcp.compute.NetworkArgs;
/// import com.pulumi.gcp.compute.Address;
/// import com.pulumi.gcp.compute.AddressArgs;
/// import com.pulumi.gcp.compute.Router;
/// import com.pulumi.gcp.compute.RouterArgs;
/// import com.pulumi.gcp.compute.inputs.RouterBgpArgs;
/// import com.pulumi.gcp.compute.InterconnectAttachment;
/// import com.pulumi.gcp.compute.InterconnectAttachmentArgs;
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
///         var network = new Network("network", NetworkArgs.builder()
///             .name("test-network")
///             .autoCreateSubnetworks(false)
///             .build());
///
///         var address = new Address("address", AddressArgs.builder()
///             .name("test-address")
///             .addressType("INTERNAL")
///             .purpose("IPSEC_INTERCONNECT")
///             .address("192.168.1.0")
///             .prefixLength(29)
///             .network(network.selfLink())
///             .build());
///
///         var router = new Router("router", RouterArgs.builder()
///             .name("test-router")
///             .network(network.name())
///             .encryptedInterconnectRouter(true)
///             .bgp(RouterBgpArgs.builder()
///                 .asn(16550)
///                 .build())
///             .build());
///
///         var ipsec_encrypted_interconnect_attachment = new InterconnectAttachment("ipsec-encrypted-interconnect-attachment", InterconnectAttachmentArgs.builder()
///             .name("test-interconnect-attachment")
///             .edgeAvailabilityDomain("AVAILABILITY_DOMAIN_1")
///             .type("PARTNER")
///             .router(router.id())
///             .encryption("IPSEC")
///             .ipsecInternalAddresses(address.selfLink())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   ipsec-encrypted-interconnect-attachment:
///     type: gcp:compute:InterconnectAttachment
///     properties:
///       name: test-interconnect-attachment
///       edgeAvailabilityDomain: AVAILABILITY_DOMAIN_1
///       type: PARTNER
///       router: ${router.id}
///       encryption: IPSEC
///       ipsecInternalAddresses:
///         - ${address.selfLink}
///   address:
///     type: gcp:compute:Address
///     properties:
///       name: test-address
///       addressType: INTERNAL
///       purpose: IPSEC_INTERCONNECT
///       address: 192.168.1.0
///       prefixLength: 29
///       network: ${network.selfLink}
///   router:
///     type: gcp:compute:Router
///     properties:
///       name: test-router
///       network: ${network.name}
///       encryptedInterconnectRouter: true
///       bgp:
///         asn: 16550
///   network:
///     type: gcp:compute:Network
///     properties:
///       name: test-network
///       autoCreateSubnetworks: false
/// ```
///
///
/// ### Compute Interconnect Attachment Custom Ranges
///
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const foobarNetwork = new gcp.compute.Network("foobar", {
///     name: "test-network",
///     autoCreateSubnetworks: false,
/// });
/// const foobar = new gcp.compute.Router("foobar", {
///     name: "test-router",
///     network: foobarNetwork.name,
///     bgp: {
///         asn: 16550,
///     },
/// });
/// const custom_ranges_interconnect_attachment = new gcp.compute.InterconnectAttachment("custom-ranges-interconnect-attachment", {
///     name: "test-custom-ranges-interconnect-attachment",
///     edgeAvailabilityDomain: "AVAILABILITY_DOMAIN_1",
///     type: "PARTNER",
///     router: foobar.id,
///     mtu: "1500",
///     stackType: "IPV4_IPV6",
///     labels: {
///         mykey: "myvalue",
///     },
///     candidateCloudRouterIpAddress: "192.169.0.1/29",
///     candidateCustomerRouterIpAddress: "192.169.0.2/29",
///     candidateCloudRouterIpv6Address: "748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125",
///     candidateCustomerRouterIpv6Address: "748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// foobar_network = gcp.compute.Network("foobar",
///     name="test-network",
///     auto_create_subnetworks=False)
/// foobar = gcp.compute.Router("foobar",
///     name="test-router",
///     network=foobar_network.name,
///     bgp={
///         "asn": 16550,
///     })
/// custom_ranges_interconnect_attachment = gcp.compute.InterconnectAttachment("custom-ranges-interconnect-attachment",
///     name="test-custom-ranges-interconnect-attachment",
///     edge_availability_domain="AVAILABILITY_DOMAIN_1",
///     type="PARTNER",
///     router=foobar.id,
///     mtu="1500",
///     stack_type="IPV4_IPV6",
///     labels={
///         "mykey": "myvalue",
///     },
///     candidate_cloud_router_ip_address="192.169.0.1/29",
///     candidate_customer_router_ip_address="192.169.0.2/29",
///     candidate_cloud_router_ipv6_address="748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125",
///     candidate_customer_router_ipv6_address="748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var foobarNetwork = new Gcp.Compute.Network("foobar", new()
///     {
///         Name = "test-network",
///         AutoCreateSubnetworks = false,
///     });
///
///     var foobar = new Gcp.Compute.Router("foobar", new()
///     {
///         Name = "test-router",
///         Network = foobarNetwork.Name,
///         Bgp = new Gcp.Compute.Inputs.RouterBgpArgs
///         {
///             Asn = 16550,
///         },
///     });
///
///     var custom_ranges_interconnect_attachment = new Gcp.Compute.InterconnectAttachment("custom-ranges-interconnect-attachment", new()
///     {
///         Name = "test-custom-ranges-interconnect-attachment",
///         EdgeAvailabilityDomain = "AVAILABILITY_DOMAIN_1",
///         Type = "PARTNER",
///         Router = foobar.Id,
///         Mtu = "1500",
///         StackType = "IPV4_IPV6",
///         Labels =
///         {
///             { "mykey", "myvalue" },
///         },
///         CandidateCloudRouterIpAddress = "192.169.0.1/29",
///         CandidateCustomerRouterIpAddress = "192.169.0.2/29",
///         CandidateCloudRouterIpv6Address = "748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125",
///         CandidateCustomerRouterIpv6Address = "748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/compute"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		foobarNetwork, err := compute.NewNetwork(ctx, "foobar", &compute.NetworkArgs{
/// 			Name:                  pulumi.String("test-network"),
/// 			AutoCreateSubnetworks: pulumi.Bool(false),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		foobar, err := compute.NewRouter(ctx, "foobar", &compute.RouterArgs{
/// 			Name:    pulumi.String("test-router"),
/// 			Network: foobarNetwork.Name,
/// 			Bgp: &compute.RouterBgpArgs{
/// 				Asn: pulumi.Int(16550),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = compute.NewInterconnectAttachment(ctx, "custom-ranges-interconnect-attachment", &compute.InterconnectAttachmentArgs{
/// 			Name:                   pulumi.String("test-custom-ranges-interconnect-attachment"),
/// 			EdgeAvailabilityDomain: pulumi.String("AVAILABILITY_DOMAIN_1"),
/// 			Type:                   pulumi.String("PARTNER"),
/// 			Router:                 foobar.ID(),
/// 			Mtu:                    pulumi.String("1500"),
/// 			StackType:              pulumi.String("IPV4_IPV6"),
/// 			Labels: pulumi.StringMap{
/// 				"mykey": pulumi.String("myvalue"),
/// 			},
/// 			CandidateCloudRouterIpAddress:      pulumi.String("192.169.0.1/29"),
/// 			CandidateCustomerRouterIpAddress:   pulumi.String("192.169.0.2/29"),
/// 			CandidateCloudRouterIpv6Address:    pulumi.String("748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125"),
/// 			CandidateCustomerRouterIpv6Address: pulumi.String("748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125"),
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
/// resource "gcp_compute_interconnect_attachment" "custom-ranges-interconnect-attachment" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                     = "test-custom-ranges-interconnect-attachment"
///   edge_availability_domain = "AVAILABILITY_DOMAIN_1"
///   type                     = "PARTNER"
///   router                   = gcp_compute_router.foobar.id
///   mtu                      = 1500
///   stack_type               = "IPV4_IPV6"
///   labels = {
///     "mykey" = "myvalue"
///   }
///   candidate_cloud_router_ip_address      = "192.169.0.1/29"
///   candidate_customer_router_ip_address   = "192.169.0.2/29"
///   candidate_cloud_router_ipv6_address    = "748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125"
///   candidate_customer_router_ipv6_address = "748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125"
/// }
/// resource "gcp_compute_router" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name    = "test-router"
///   network = gcp_compute_network.foobar.name
///   bgp = {
///     asn = 16550
///   }
/// }
/// resource "gcp_compute_network" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                    = "test-network"
///   auto_create_subnetworks = false
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.compute.Network;
/// import com.pulumi.gcp.compute.NetworkArgs;
/// import com.pulumi.gcp.compute.Router;
/// import com.pulumi.gcp.compute.RouterArgs;
/// import com.pulumi.gcp.compute.inputs.RouterBgpArgs;
/// import com.pulumi.gcp.compute.InterconnectAttachment;
/// import com.pulumi.gcp.compute.InterconnectAttachmentArgs;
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
///         var foobarNetwork = new Network("foobarNetwork", NetworkArgs.builder()
///             .name("test-network")
///             .autoCreateSubnetworks(false)
///             .build());
///
///         var foobar = new Router("foobar", RouterArgs.builder()
///             .name("test-router")
///             .network(foobarNetwork.name())
///             .bgp(RouterBgpArgs.builder()
///                 .asn(16550)
///                 .build())
///             .build());
///
///         var custom_ranges_interconnect_attachment = new InterconnectAttachment("custom-ranges-interconnect-attachment", InterconnectAttachmentArgs.builder()
///             .name("test-custom-ranges-interconnect-attachment")
///             .edgeAvailabilityDomain("AVAILABILITY_DOMAIN_1")
///             .type("PARTNER")
///             .router(foobar.id())
///             .mtu("1500")
///             .stackType("IPV4_IPV6")
///             .labels(Map.of("mykey", "myvalue"))
///             .candidateCloudRouterIpAddress("192.169.0.1/29")
///             .candidateCustomerRouterIpAddress("192.169.0.2/29")
///             .candidateCloudRouterIpv6Address("748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125")
///             .candidateCustomerRouterIpv6Address("748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   custom-ranges-interconnect-attachment:
///     type: gcp:compute:InterconnectAttachment
///     properties:
///       name: test-custom-ranges-interconnect-attachment
///       edgeAvailabilityDomain: AVAILABILITY_DOMAIN_1
///       type: PARTNER
///       router: ${foobar.id}
///       mtu: 1500
///       stackType: IPV4_IPV6
///       labels:
///         mykey: myvalue
///       candidateCloudRouterIpAddress: 192.169.0.1/29
///       candidateCustomerRouterIpAddress: 192.169.0.2/29
///       candidateCloudRouterIpv6Address: 748d:2f23:6651:9455:828b:ca81:6fe0:fed1/125
///       candidateCustomerRouterIpv6Address: 748d:2f23:6651:9455:828b:ca81:6fe0:fed2/125
///   foobar:
///     type: gcp:compute:Router
///     properties:
///       name: test-router
///       network: ${foobarNetwork.name}
///       bgp:
///         asn: 16550
///   foobarNetwork:
///     type: gcp:compute:Network
///     name: foobar
///     properties:
///       name: test-network
///       autoCreateSubnetworks: false
/// ```
///
///
/// ## Import
///
/// InterconnectAttachment can be imported using any of these accepted formats:
///
/// * `projects/{{project}}/regions/{{region}}/interconnectAttachments/{{name}}`
/// * `{{project}}/{{region}}/{{name}}`
/// * `{{region}}/{{name}}`
/// * `{{name}}`
///
///
/// When using the `pulumi import` command, InterconnectAttachment can be imported using one of the formats above. For example:
///
/// ```sh
/// $ pulumi import gcp:compute/interconnectAttachment:InterconnectAttachment default projects/{{project}}/regions/{{region}}/interconnectAttachments/{{name}}
/// $ pulumi import gcp:compute/interconnectAttachment:InterconnectAttachment default {{project}}/{{region}}/{{name}}
/// $ pulumi import gcp:compute/interconnectAttachment:InterconnectAttachment default {{region}}/{{name}}
/// $ pulumi import gcp:compute/interconnectAttachment:InterconnectAttachment default {{name}}
/// ```
class InterconnectAttachment extends pulumi.CustomResource {
  /// Whether the VLAN attachment is enabled or disabled.  When using
  /// PARTNER type this will Pre-Activate the interconnect attachment
  late final pulumi.Output<bool?> adminEnabled;

  /// URL of the AttachmentGroup that includes this Attachment.
  late final pulumi.Output<String> attachmentGroup;

  /// Provisioned bandwidth capacity for the interconnect attachment.
  /// For attachments of type DEDICATED, the user can set the bandwidth.
  /// For attachments of type PARTNER, the Google Partner that is operating the interconnect must set the bandwidth.
  /// Output only for PARTNER type, mutable for PARTNER_PROVIDER and DEDICATED,
  /// Defaults to BPS_10G
  /// Possible values are: `BPS_50M`, `BPS_100M`, `BPS_200M`, `BPS_300M`, `BPS_400M`, `BPS_500M`, `BPS_1G`, `BPS_2G`, `BPS_5G`, `BPS_10G`, `BPS_20G`, `BPS_50G`, `BPS_100G`, `BPS_400G`.
  late final pulumi.Output<String> bandwidth;

  /// Single IPv4 address + prefix length to be configured on the cloud router interface for this
  /// interconnect attachment. Example: 203.0.113.1/29
  late final pulumi.Output<String?> candidateCloudRouterIpAddress;

  /// Single IPv6 address + prefix length to be configured on the cloud router interface for this
  /// interconnect attachment. Example: 2001:db8::1/125
  late final pulumi.Output<String?> candidateCloudRouterIpv6Address;

  /// Single IPv4 address + prefix length to be configured on the customer router interface for this
  /// interconnect attachment. Example: 203.0.113.2/29
  late final pulumi.Output<String?> candidateCustomerRouterIpAddress;

  /// Single IPv6 address + prefix length to be configured on the customer router interface for this
  /// interconnect attachment. Example: 2001:db8::2/125
  late final pulumi.Output<String?> candidateCustomerRouterIpv6Address;

  /// Up to 16 candidate prefixes that can be used to restrict the allocation
  /// of cloudRouterIpAddress and customerRouterIpAddress for this attachment.
  /// All prefixes must be within link-local address space (169.254.0.0/16)
  /// and must be /29 or shorter (/28, /27, etc). Google will attempt to select
  /// an unused /29 from the supplied candidate prefix(es). The request will
  /// fail if all possible /29s are in use on Google's edge. If not supplied,
  /// Google will randomly select an unused /29 from all of link-local space.
  late final pulumi.Output<List<String>?> candidateSubnets;

  /// IPv4 address + prefix length to be configured on Cloud Router
  /// Interface for this interconnect attachment.
  late final pulumi.Output<String> cloudRouterIpAddress;

  /// IPv6 address + prefix length to be configured on Cloud Router
  /// Interface for this interconnect attachment.
  late final pulumi.Output<String> cloudRouterIpv6Address;

  /// Creation timestamp in RFC3339 text format.
  late final pulumi.Output<String> creationTimestamp;

  /// IPv4 address + prefix length to be configured on the customer
  /// router subinterface for this interconnect attachment.
  late final pulumi.Output<String> customerRouterIpAddress;

  /// IPv6 address + prefix length to be configured on the customer
  /// router subinterface for this interconnect attachment.
  late final pulumi.Output<String> customerRouterIpv6Address;

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  late final pulumi.Output<String> deletionPolicy;

  /// An optional description of this resource.
  late final pulumi.Output<String?> description;

  /// Desired availability domain for the attachment. Only available for type
  /// PARTNER, at creation time. For improved reliability, customers should
  /// configure a pair of attachments with one per availability domain. The
  /// selected availability domain will be provided to the Partner via the
  /// pairing key so that the provisioned circuit will lie in the specified
  /// domain. If not specified, the value will default to AVAILABILITY_DOMAIN_ANY.
  late final pulumi.Output<String> edgeAvailabilityDomain;

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  late final pulumi.Output<Map<String, String>> effectiveLabels;

  /// Indicates the user-supplied encryption option of this interconnect
  /// attachment. Can only be specified at attachment creation for PARTNER or
  /// DEDICATED attachments.
  /// * NONE - This is the default value, which means that the VLAN attachment
  /// carries unencrypted traffic. VMs are able to send traffic to, or receive
  /// traffic from, such a VLAN attachment.
  /// * IPSEC - The VLAN attachment carries only encrypted traffic that is
  /// encrypted by an IPsec device, such as an HA VPN gateway or third-party
  /// IPsec VPN. VMs cannot directly send traffic to, or receive traffic from,
  /// such a VLAN attachment. To use HA VPN over Cloud Interconnect, the VLAN
  /// attachment must be created with this option.
  /// Default value is `NONE`.
  /// Possible values are: `NONE`, `IPSEC`.
  late final pulumi.Output<String?> encryption;

  /// Google reference ID, to be used when raising support tickets with
  /// Google or otherwise to debug backend connectivity issues.
  late final pulumi.Output<String> googleReferenceId;

  /// URL of the underlying Interconnect object that this attachment's
  /// traffic will traverse through. Required if type is DEDICATED, must not
  /// be set if type is PARTNER.
  late final pulumi.Output<String?> interconnect;

  /// URL of addresses that have been reserved for the interconnect attachment,
  /// Used only for interconnect attachment that has the encryption option as
  /// IPSEC.
  /// The addresses must be RFC 1918 IP address ranges. When creating HA VPN
  /// gateway over the interconnect attachment, if the attachment is configured
  /// to use an RFC 1918 IP address, then the VPN gateway's IP address will be
  /// allocated from the IP address range specified here.
  /// For example, if the HA VPN gateway's interface 0 is paired to this
  /// interconnect attachment, then an RFC 1918 IP address for the VPN gateway
  /// interface 0 will be allocated from the IP address specified for this
  /// interconnect attachment.
  /// If this field is not specified for interconnect attachment that has
  /// encryption option as IPSEC, later on when creating HA VPN gateway on this
  /// interconnect attachment, the HA VPN gateway's IP address will be
  /// allocated from regional external IP address pool.
  late final pulumi.Output<List<String>?> ipsecInternalAddresses;

  /// L2 Interconnect Attachment related configuration.
  /// Structure is documented below.
  late final pulumi.Output<InterconnectAttachmentL2Forwarding?> l2Forwarding;

  /// A fingerprint for the labels being applied to this Interconnect, which is essentially a hash
  /// of the labels set used for optimistic locking. The fingerprint is initially generated by
  /// Compute Engine and changes after every request to modify or update labels.
  /// You must always provide an up-to-date fingerprint hash in order to update or change labels,
  /// otherwise the request will fail with error 412 conditionNotMet.
  late final pulumi.Output<String> labelFingerprint;

  /// Labels for this resource. These can only be added or modified by the setLabels
  /// method. Each label key/value pair must comply with RFC1035. Label values may be empty.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  late final pulumi.Output<Map<String, String>?> labels;

  /// Maximum Transmission Unit (MTU), in bytes, of packets passing through this interconnect attachment.
  /// Valid values are 1440, 1460, 1500, and 8896. If not specified, the value will default to 1440.
  late final pulumi.Output<String> mtu;

  /// Name of the resource. Provided by the client when the resource is created. The
  /// name must be 1-63 characters long, and comply with RFC1035. Specifically, the
  /// name must be 1-63 characters long and match the regular expression
  /// `a-z?` which means the first character must be a
  /// lowercase letter, and all following characters must be a dash, lowercase
  /// letter, or digit, except the last character, which cannot be a dash.
  late final pulumi.Output<String> name;

  /// [Output only for type PARTNER. Not present for DEDICATED]. The opaque
  /// identifier of an PARTNER attachment used to initiate provisioning with
  /// a selected partner. Of the form "XXXXX/region/domain"
  late final pulumi.Output<String> pairingKey;

  /// Additional params passed with the request, but not persisted as part of resource payload
  /// Structure is documented below.
  late final pulumi.Output<InterconnectAttachmentParams?> params;

  /// [Output only for type PARTNER. Not present for DEDICATED]. Optional
  /// BGP ASN for the router that should be supplied by a layer 3 Partner if
  /// they configured BGP on behalf of the customer.
  late final pulumi.Output<String> partnerAsn;

  /// Information specific to an InterconnectAttachment. This property
  /// is populated if the interconnect that this is attached to is of type DEDICATED.
  /// Structure is documented below.
  late final pulumi.Output<List<InterconnectAttachmentPrivateInterconnectInfo>>
  privateInterconnectInfos;

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  late final pulumi.Output<String> project;

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  late final pulumi.Output<Map<String, String>> pulumiLabels;

  /// Region where the regional interconnect attachment resides.
  late final pulumi.Output<String> region;

  /// URL of the cloud router to be used for dynamic routing. This router must be in
  /// the same region as this InterconnectAttachment. The InterconnectAttachment will
  /// automatically connect the Interconnect to the network & region within which the
  /// Cloud Router is configured.
  late final pulumi.Output<String?> router;

  /// The URI of the created resource.
  late final pulumi.Output<String> selfLink;

  /// The stack type for this interconnect attachment to identify whether the IPv6
  /// feature is enabled or not. If not specified, IPV4_ONLY will be used.
  /// This field can be both set at interconnect attachments creation and update
  /// interconnect attachment operations.
  /// Possible values are: `IPV4_IPV6`, `IPV4_ONLY`.
  late final pulumi.Output<String> stackType;

  /// [Output Only] The current state of this attachment's functionality.
  late final pulumi.Output<String> state;

  /// Length of the IPv4 subnet mask. Allowed values: 29 (default), 30. The default value is 29,
  /// except for Cross-Cloud Interconnect connections that use an InterconnectRemoteLocation with a
  /// constraints.subnetLengthRange.min equal to 30. For example, connections that use an Azure
  /// remote location fall into this category. In these cases, the default value is 30, and
  /// requesting 29 returns an error. Where both 29 and 30 are allowed, 29 is preferred, because it
  /// gives Google Cloud Support more debugging visibility.
  late final pulumi.Output<int?> subnetLength;

  /// The type of InterconnectAttachment you wish to create. Defaults to
  /// DEDICATED.
  /// Possible values are: `DEDICATED`, `PARTNER`, `PARTNER_PROVIDER`, `L2_DEDICATED`.
  late final pulumi.Output<String> type;

  /// The IEEE 802.1Q VLAN tag for this attachment, in the range 2-4094. When
  /// using PARTNER type this will be managed upstream.
  late final pulumi.Output<int> vlanTag8021q;

  /// Creates a new [InterconnectAttachment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [InterconnectAttachment]. {@macro pulumi_compute_interconnect_attachment_interconnect_attachment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  InterconnectAttachment(
    String name, {
    InterconnectAttachmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:compute/interconnectAttachment:InterconnectAttachment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '10.6.0').merge(options),
         additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
       ) {
    adminEnabled = registerOutput<bool?>('adminEnabled');
    attachmentGroup = registerOutput<String>('attachmentGroup');
    bandwidth = registerOutput<String>('bandwidth');
    candidateCloudRouterIpAddress = registerOutput<String?>(
      'candidateCloudRouterIpAddress',
    );
    candidateCloudRouterIpv6Address = registerOutput<String?>(
      'candidateCloudRouterIpv6Address',
    );
    candidateCustomerRouterIpAddress = registerOutput<String?>(
      'candidateCustomerRouterIpAddress',
    );
    candidateCustomerRouterIpv6Address = registerOutput<String?>(
      'candidateCustomerRouterIpv6Address',
    );
    candidateSubnets = registerOutput<List<String>?>(
      'candidateSubnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    cloudRouterIpAddress = registerOutput<String>('cloudRouterIpAddress');
    cloudRouterIpv6Address = registerOutput<String>('cloudRouterIpv6Address');
    creationTimestamp = registerOutput<String>('creationTimestamp');
    customerRouterIpAddress = registerOutput<String>('customerRouterIpAddress');
    customerRouterIpv6Address = registerOutput<String>(
      'customerRouterIpv6Address',
    );
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    edgeAvailabilityDomain = registerOutput<String>('edgeAvailabilityDomain');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    encryption = registerOutput<String?>('encryption');
    googleReferenceId = registerOutput<String>('googleReferenceId');
    interconnect = registerOutput<String?>('interconnect');
    ipsecInternalAddresses = registerOutput<List<String>?>(
      'ipsecInternalAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    l2Forwarding = registerOutput<InterconnectAttachmentL2Forwarding?>(
      'l2Forwarding',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentL2Forwarding.fromMap,
      ),
    );
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    mtu = registerOutput<String>('mtu');
    this.name = registerOutput<String>('name');
    pairingKey = registerOutput<String>('pairingKey');
    params = registerOutput<InterconnectAttachmentParams?>(
      'params',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentParams.fromMap,
      ),
    );
    partnerAsn = registerOutput<String>('partnerAsn');
    privateInterconnectInfos =
        registerOutput<List<InterconnectAttachmentPrivateInterconnectInfo>>(
          'privateInterconnectInfos',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              InterconnectAttachmentPrivateInterconnectInfo.fromMap,
            ),
          ),
        );
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    region = registerOutput<String>('region');
    router = registerOutput<String?>('router');
    selfLink = registerOutput<String>('selfLink');
    stackType = registerOutput<String>('stackType');
    state = registerOutput<String>('state');
    subnetLength = registerOutput<int?>('subnetLength');
    type = registerOutput<String>('type');
    vlanTag8021q = registerOutput<int>('vlanTag8021q');
  }

  /// Gets an existing [InterconnectAttachment] resource's state with the given [name] and [id].
  static InterconnectAttachment get(
    String name,
    pulumi.Input<String> id, {
    InterconnectAttachmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return InterconnectAttachment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  InterconnectAttachment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'gcp:compute/interconnectAttachment:InterconnectAttachment',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    adminEnabled = registerOutput<bool?>('adminEnabled');
    attachmentGroup = registerOutput<String>('attachmentGroup');
    bandwidth = registerOutput<String>('bandwidth');
    candidateCloudRouterIpAddress = registerOutput<String?>(
      'candidateCloudRouterIpAddress',
    );
    candidateCloudRouterIpv6Address = registerOutput<String?>(
      'candidateCloudRouterIpv6Address',
    );
    candidateCustomerRouterIpAddress = registerOutput<String?>(
      'candidateCustomerRouterIpAddress',
    );
    candidateCustomerRouterIpv6Address = registerOutput<String?>(
      'candidateCustomerRouterIpv6Address',
    );
    candidateSubnets = registerOutput<List<String>?>(
      'candidateSubnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    cloudRouterIpAddress = registerOutput<String>('cloudRouterIpAddress');
    cloudRouterIpv6Address = registerOutput<String>('cloudRouterIpv6Address');
    creationTimestamp = registerOutput<String>('creationTimestamp');
    customerRouterIpAddress = registerOutput<String>('customerRouterIpAddress');
    customerRouterIpv6Address = registerOutput<String>(
      'customerRouterIpv6Address',
    );
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    edgeAvailabilityDomain = registerOutput<String>('edgeAvailabilityDomain');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    encryption = registerOutput<String?>('encryption');
    googleReferenceId = registerOutput<String>('googleReferenceId');
    interconnect = registerOutput<String?>('interconnect');
    ipsecInternalAddresses = registerOutput<List<String>?>(
      'ipsecInternalAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    l2Forwarding = registerOutput<InterconnectAttachmentL2Forwarding?>(
      'l2Forwarding',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentL2Forwarding.fromMap,
      ),
    );
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    mtu = registerOutput<String>('mtu');
    this.name = registerOutput<String>('name');
    pairingKey = registerOutput<String>('pairingKey');
    params = registerOutput<InterconnectAttachmentParams?>(
      'params',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentParams.fromMap,
      ),
    );
    partnerAsn = registerOutput<String>('partnerAsn');
    privateInterconnectInfos =
        registerOutput<List<InterconnectAttachmentPrivateInterconnectInfo>>(
          'privateInterconnectInfos',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              InterconnectAttachmentPrivateInterconnectInfo.fromMap,
            ),
          ),
        );
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    region = registerOutput<String>('region');
    router = registerOutput<String?>('router');
    selfLink = registerOutput<String>('selfLink');
    stackType = registerOutput<String>('stackType');
    this.state = registerOutput<String>('state');
    subnetLength = registerOutput<int?>('subnetLength');
    type = registerOutput<String>('type');
    vlanTag8021q = registerOutput<int>('vlanTag8021q');
  }

  /// Creates a typed reference to an existing [InterconnectAttachment] resource.
  InterconnectAttachment.reference(String urn)
    : super(
        'gcp:compute/interconnectAttachment:InterconnectAttachment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['effectiveLabels', 'pulumiLabels'],
        isResourceReference: true,
      ) {
    adminEnabled = registerOutput<bool?>('adminEnabled');
    attachmentGroup = registerOutput<String>('attachmentGroup');
    bandwidth = registerOutput<String>('bandwidth');
    candidateCloudRouterIpAddress = registerOutput<String?>(
      'candidateCloudRouterIpAddress',
    );
    candidateCloudRouterIpv6Address = registerOutput<String?>(
      'candidateCloudRouterIpv6Address',
    );
    candidateCustomerRouterIpAddress = registerOutput<String?>(
      'candidateCustomerRouterIpAddress',
    );
    candidateCustomerRouterIpv6Address = registerOutput<String?>(
      'candidateCustomerRouterIpv6Address',
    );
    candidateSubnets = registerOutput<List<String>?>(
      'candidateSubnets',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    cloudRouterIpAddress = registerOutput<String>('cloudRouterIpAddress');
    cloudRouterIpv6Address = registerOutput<String>('cloudRouterIpv6Address');
    creationTimestamp = registerOutput<String>('creationTimestamp');
    customerRouterIpAddress = registerOutput<String>('customerRouterIpAddress');
    customerRouterIpv6Address = registerOutput<String>(
      'customerRouterIpv6Address',
    );
    deletionPolicy = registerOutput<String>('deletionPolicy');
    description = registerOutput<String?>('description');
    edgeAvailabilityDomain = registerOutput<String>('edgeAvailabilityDomain');
    effectiveLabels = registerOutput<Map<String, String>>(
      'effectiveLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    encryption = registerOutput<String?>('encryption');
    googleReferenceId = registerOutput<String>('googleReferenceId');
    interconnect = registerOutput<String?>('interconnect');
    ipsecInternalAddresses = registerOutput<List<String>?>(
      'ipsecInternalAddresses',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    l2Forwarding = registerOutput<InterconnectAttachmentL2Forwarding?>(
      'l2Forwarding',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentL2Forwarding.fromMap,
      ),
    );
    labelFingerprint = registerOutput<String>('labelFingerprint');
    labels = registerOutput<Map<String, String>?>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    mtu = registerOutput<String>('mtu');
    name = registerOutput<String>('name');
    pairingKey = registerOutput<String>('pairingKey');
    params = registerOutput<InterconnectAttachmentParams?>(
      'params',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        InterconnectAttachmentParams.fromMap,
      ),
    );
    partnerAsn = registerOutput<String>('partnerAsn');
    privateInterconnectInfos =
        registerOutput<List<InterconnectAttachmentPrivateInterconnectInfo>>(
          'privateInterconnectInfos',
          decoder: (raw) => pulumi.decodeOptional(
            raw,
            (value) => pulumi.decodeObjectList(
              value,
              InterconnectAttachmentPrivateInterconnectInfo.fromMap,
            ),
          ),
        );
    project = registerOutput<String>('project');
    pulumiLabels = registerOutput<Map<String, String>>(
      'pulumiLabels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isSecret: true,
    );
    region = registerOutput<String>('region');
    router = registerOutput<String?>('router');
    selfLink = registerOutput<String>('selfLink');
    stackType = registerOutput<String>('stackType');
    state = registerOutput<String>('state');
    subnetLength = registerOutput<int?>('subnetLength');
    type = registerOutput<String>('type');
    vlanTag8021q = registerOutput<int>('vlanTag8021q');
  }
}
