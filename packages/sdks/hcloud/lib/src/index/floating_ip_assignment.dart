import 'package:pulumi/pulumi.dart' as pulumi;
import 'floating_ip_assignment_args.dart';
import 'floating_ip_assignment_state.dart';

/// Provides a Hetzner Cloud Floating IP Assignment resource.
///
/// See the [Floating IP API documentation](https://docs.hetzner.cloud/reference/cloud#tag/floating-ips) for more details.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as hcloud from "@pulumi/hcloud";
///
/// const mainServer = new hcloud.Server("main", {
///     name: "server",
///     image: "ubuntu-24.04",
///     serverType: "cx23",
///     location: "hel1",
/// });
/// const mainFloatingIp = new hcloud.FloatingIp("main", {
///     name: "floating-ip",
///     type: "ipv4",
///     homeLocation: "hel1",
///     labels: {
///         key: "value",
///     },
/// });
/// const main = new hcloud.FloatingIpAssignment("main", {
///     floatingIpId: mainFloatingIp.id.apply(x =>Number(x)),
///     serverId: mainServer.id.apply(x =>Number(x)),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_hcloud as hcloud
///
/// main_server = hcloud.Server("main",
///     name="server",
///     image="ubuntu-24.04",
///     server_type="cx23",
///     location="hel1")
/// main_floating_ip = hcloud.FloatingIp("main",
///     name="floating-ip",
///     type="ipv4",
///     home_location="hel1",
///     labels={
///         "key": "value",
///     })
/// main = hcloud.FloatingIpAssignment("main",
///     floating_ip_id=main_floating_ip.id.apply(lambda x: int(x)),
///     server_id=main_server.id.apply(lambda x: int(x)))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using HCloud = Pulumi.HCloud;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var mainServer = new HCloud.Server("main", new()
///     {
///         Name = "server",
///         Image = "ubuntu-24.04",
///         ServerType = "cx23",
///         Location = "hel1",
///     });
///
///     var mainFloatingIp = new HCloud.FloatingIp("main", new()
///     {
///         Name = "floating-ip",
///         Type = "ipv4",
///         HomeLocation = "hel1",
///         Labels =
///         {
///             { "key", "value" },
///         },
///     });
///
///     var main = new HCloud.FloatingIpAssignment("main", new()
///     {
///         FloatingIpId = mainFloatingIp.Id.Apply(x => int.Parse(x, System.Globalization.CultureInfo.InvariantCulture)),
///         ServerId = mainServer.Id.Apply(x => int.Parse(x, System.Globalization.CultureInfo.InvariantCulture)),
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"strconv"
///
/// 	"github.com/pulumi/pulumi-hcloud/sdk/go/hcloud"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		mainServer, err := hcloud.NewServer(ctx, "main", &hcloud.ServerArgs{
/// 			Name:       pulumi.String("server"),
/// 			Image:      pulumi.String("ubuntu-24.04"),
/// 			ServerType: pulumi.String("cx23"),
/// 			Location:   pulumi.String("hel1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		mainFloatingIp, err := hcloud.NewFloatingIp(ctx, "main", &hcloud.FloatingIpArgs{
/// 			Name:         pulumi.String("floating-ip"),
/// 			Type:         pulumi.String("ipv4"),
/// 			HomeLocation: pulumi.String("hel1"),
/// 			Labels: pulumi.StringMap{
/// 				"key": pulumi.String("value"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = hcloud.NewFloatingIpAssignment(ctx, "main", &hcloud.FloatingIpAssignmentArgs{
/// 			FloatingIpId: mainFloatingIp.ID().ToStringOutput().ApplyT(strconv.Atoi).(pulumi.IntOutput),
/// 			ServerId:     mainServer.ID().ToStringOutput().ApplyT(strconv.Atoi).(pulumi.IntOutput),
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
///     hcloud = {
///       source = "pulumi/hcloud"
///     }
///   }
/// }
///
/// resource "hcloud_floating_ip_assignment" "main" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   floating_ip_id = hcloud_floating_ip.main.id
///   server_id      = hcloud_server.main.id
/// }
/// resource "hcloud_server" "main" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "server"
///   image       = "ubuntu-24.04"
///   server_type = "cx23"
///   location    = "hel1"
/// }
/// resource "hcloud_floating_ip" "main" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name          = "floating-ip"
///   type          = "ipv4"
///   home_location = "hel1"
///   labels = {
///     "key" = "value"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.hcloud.Server;
/// import com.pulumi.hcloud.ServerArgs;
/// import com.pulumi.hcloud.FloatingIp;
/// import com.pulumi.hcloud.FloatingIpArgs;
/// import com.pulumi.hcloud.FloatingIpAssignment;
/// import com.pulumi.hcloud.FloatingIpAssignmentArgs;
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
///         var mainServer = new Server("mainServer", ServerArgs.builder()
///             .name("server")
///             .image("ubuntu-24.04")
///             .serverType("cx23")
///             .location("hel1")
///             .build());
///
///         var mainFloatingIp = new FloatingIp("mainFloatingIp", FloatingIpArgs.builder()
///             .name("floating-ip")
///             .type("ipv4")
///             .homeLocation("hel1")
///             .labels(Map.of("key", "value"))
///             .build());
///
///         var main = new FloatingIpAssignment("main", FloatingIpAssignmentArgs.builder()
///             .floatingIpId(mainFloatingIp.id())
///             .serverId(mainServer.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   main:
///     type: hcloud:FloatingIpAssignment
///     properties:
///       floatingIpId: ${mainFloatingIp.id}
///       serverId: ${mainServer.id}
///   mainServer:
///     type: hcloud:Server
///     name: main
///     properties:
///       name: server
///       image: ubuntu-24.04
///       serverType: cx23
///       location: hel1
///   mainFloatingIp:
///     type: hcloud:FloatingIp
///     name: main
///     properties:
///       name: floating-ip
///       type: ipv4
///       homeLocation: hel1
///       labels:
///         key: value
/// ```
///
///
/// ## Import
///
/// The `pulumi import` command can be used, for example:
///
/// ```sh
/// $ pulumi import hcloud:index/floatingIpAssignment:FloatingIpAssignment example "$FLOATING_IP_ID"
/// ```
class FloatingIpAssignment extends pulumi.CustomResource {
  /// ID of the Floating IP.
  late final pulumi.Output<int> floatingIpId;
  /// ID of the Server the Floating IP is assigned to.
  late final pulumi.Output<int> serverId;

  /// Creates a new [FloatingIpAssignment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FloatingIpAssignment]. {@macro pulumi_index_floating_ip_assignment_floating_ip_assignment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FloatingIpAssignment(
    String name, {
    FloatingIpAssignmentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'hcloud:index/floatingIpAssignment:FloatingIpAssignment',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '1.45.0').merge(options),
        ) {
    floatingIpId = registerOutput<int>('floatingIpId');
    serverId = registerOutput<int>('serverId');
  }

  /// Gets an existing [FloatingIpAssignment] resource's state with the given [name] and [id].
  static FloatingIpAssignment get(
    String name,
    pulumi.Input<String> id, {
    FloatingIpAssignmentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return FloatingIpAssignment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  FloatingIpAssignment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'hcloud:index/floatingIpAssignment:FloatingIpAssignment',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    floatingIpId = registerOutput<int>('floatingIpId');
    serverId = registerOutput<int>('serverId');
  }

  /// Creates a typed reference to an existing [FloatingIpAssignment] resource.
  FloatingIpAssignment.reference(String urn)
    : super(
        'hcloud:index/floatingIpAssignment:FloatingIpAssignment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    floatingIpId = registerOutput<int>('floatingIpId');
    serverId = registerOutput<int>('serverId');
  }
}
