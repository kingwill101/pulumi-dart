import 'package:pulumi/pulumi.dart' as pulumi;

import 'floating_ip_args.dart';
import 'floating_ip_state.dart';

/// Provides a Hetzner Cloud Floating IP resource.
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
/// const main = new hcloud.Server("main", {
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
///     serverId: main.id.apply(x =>Number(x)),
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_hcloud as hcloud
///
/// main = hcloud.Server("main",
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
///     },
///     server_id=main.id.apply(lambda x: int(x)))
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using HCloud = Pulumi.HCloud;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var main = new HCloud.Server("main", new()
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
///         ServerId = main.Id.Apply(x => int.Parse(x, System.Globalization.CultureInfo.InvariantCulture)),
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
/// 		main, err := hcloud.NewServer(ctx, "main", &hcloud.ServerArgs{
/// 			Name:       pulumi.String("server"),
/// 			Image:      pulumi.String("ubuntu-24.04"),
/// 			ServerType: pulumi.String("cx23"),
/// 			Location:   pulumi.String("hel1"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = hcloud.NewFloatingIp(ctx, "main", &hcloud.FloatingIpArgs{
/// 			Name:         pulumi.String("floating-ip"),
/// 			Type:         pulumi.String("ipv4"),
/// 			HomeLocation: pulumi.String("hel1"),
/// 			Labels: pulumi.StringMap{
/// 				"key": pulumi.String("value"),
/// 			},
/// 			ServerId: main.ID().ToStringOutput().ApplyT(strconv.Atoi).(pulumi.IntOutput),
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
///   server_id = hcloud_server.main.id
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
///         var main = new Server("main", ServerArgs.builder()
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
///             .serverId(main.id())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   main:
///     type: hcloud:Server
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
///       serverId: ${main.id}
/// ```
///
///
/// ## Import
///
/// The `pulumi import` command can be used, for example:
///
/// ```sh
/// $ pulumi import hcloud:index/floatingIp:FloatingIp example "$FLOATING_IP_ID"
/// ```
class FloatingIp extends pulumi.CustomResource {
  /// Whether delete protection is enabled.
  late final pulumi.Output<bool> deleteProtection;

  /// Description of the Floating IP.
  late final pulumi.Output<String> description;

  /// Name of the Location for the Floating IP (routing is optimized for that location). Optional if `serverId` attribute is passed. See the [Hetzner Docs](https://docs.hetzner.com/cloud/general/locations/#what-locations-are-there) for more details about locations.
  late final pulumi.Output<String> homeLocation;

  /// IP address of the Floating IP.
  late final pulumi.Output<String> ipAddress;

  /// IP network of the Floating IP for IPv6 addresses. Only set if `type` is `ipv6`.
  late final pulumi.Output<String> ipNetwork;

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  late final pulumi.Output<Map<String, String>> labels;

  /// Name of the Floating IP.
  late final pulumi.Output<String> name;

  /// ID of the Server the Floating IP should be assigned to. Optional if the `homeLocation` attribute is passed.
  late final pulumi.Output<int> serverId;

  /// Type of the Floating IP (`ipv4` or `ipv6`).
  late final pulumi.Output<String> type;

  /// Creates a new [FloatingIp].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FloatingIp]. {@macro pulumi_index_floating_ip_floating_ip_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FloatingIp(
    String name, {
    FloatingIpArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'hcloud:index/floatingIp:FloatingIp',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '1.45.0').merge(options),
       ) {
    deleteProtection = registerOutput<bool>('deleteProtection');
    description = registerOutput<String>('description');
    homeLocation = registerOutput<String>('homeLocation');
    ipAddress = registerOutput<String>('ipAddress');
    ipNetwork = registerOutput<String>('ipNetwork');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    serverId = registerOutput<int>('serverId');
    type = registerOutput<String>('type');
  }

  /// Gets an existing [FloatingIp] resource's state with the given [name] and [id].
  static FloatingIp get(
    String name,
    pulumi.Input<String> id, {
    FloatingIpState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return FloatingIp._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  FloatingIp._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'hcloud:index/floatingIp:FloatingIp',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    deleteProtection = registerOutput<bool>('deleteProtection');
    description = registerOutput<String>('description');
    homeLocation = registerOutput<String>('homeLocation');
    ipAddress = registerOutput<String>('ipAddress');
    ipNetwork = registerOutput<String>('ipNetwork');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    serverId = registerOutput<int>('serverId');
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [FloatingIp] resource.
  FloatingIp.reference(String urn)
    : super(
        'hcloud:index/floatingIp:FloatingIp',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    deleteProtection = registerOutput<bool>('deleteProtection');
    description = registerOutput<String>('description');
    homeLocation = registerOutput<String>('homeLocation');
    ipAddress = registerOutput<String>('ipAddress');
    ipNetwork = registerOutput<String>('ipNetwork');
    labels = registerOutput<Map<String, String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    serverId = registerOutput<int>('serverId');
    type = registerOutput<String>('type');
  }
}
