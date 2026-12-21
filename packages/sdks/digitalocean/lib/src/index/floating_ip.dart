import 'package:pulumi/pulumi.dart' as pulumi;
import 'floating_ip_args.dart';
import 'floating_ip_state.dart';

/// &gt; **Deprecated:** DigitalOcean Floating IPs have been renamed reserved IPs. This resource will be removed in a future release. Please use `digitalocean.ReservedIp` instead.
///
/// Provides a DigitalOcean Floating IP to represent a publicly-accessible static IP addresses that can be mapped to one of your Droplets.
///
/// &gt; **NOTE:** Floating IPs can be assigned to a Droplet either directly on the `digitalocean.FloatingIp` resource by setting a `dropletId` or using the `digitalocean.FloatingIpAssignment` resource, but the two cannot be used together.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const foobar = new digitalocean.Droplet("foobar", {
///     name: "baz",
///     size: digitalocean.DropletSlug.DropletS1VCPU1GB,
///     image: "ubuntu-18-04-x64",
///     region: digitalocean.Region.SGP1,
///     ipv6: true,
///     privateNetworking: true,
/// });
/// const foobarFloatingIp = new digitalocean.FloatingIp("foobar", {
///     dropletId: foobar.id.apply(x =>Number(x)),
///     region: foobar.region,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// foobar = digitalocean.Droplet("foobar",
///     name="baz",
///     size=digitalocean.DropletSlug.DROPLET_S1_VCPU1_GB,
///     image="ubuntu-18-04-x64",
///     region=digitalocean.Region.SGP1,
///     ipv6=True,
///     private_networking=True)
/// foobar_floating_ip = digitalocean.FloatingIp("foobar",
///     droplet_id=foobar.id.apply(lambda x: int(x)),
///     region=foobar.region)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var foobar = new DigitalOcean.Droplet("foobar", new()
///     {
///         Name = "baz",
///         Size = DigitalOcean.DropletSlug.DropletS1VCPU1GB,
///         Image = "ubuntu-18-04-x64",
///         Region = DigitalOcean.Region.SGP1,
///         Ipv6 = true,
///         PrivateNetworking = true,
///     });
///
///     var foobarFloatingIp = new DigitalOcean.FloatingIp("foobar", new()
///     {
///         DropletId = foobar.Id.Apply(x => int.Parse(x, System.Globalization.CultureInfo.InvariantCulture)),
///         Region = foobar.Region,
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
/// 	"github.com/pulumi/pulumi-digitalocean/sdk/v4/go/digitalocean"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		foobar, err := digitalocean.NewDroplet(ctx, "foobar", &digitalocean.DropletArgs{
/// 			Name:              pulumi.String("baz"),
/// 			Size:              pulumi.String(digitalocean.DropletSlugDropletS1VCPU1GB),
/// 			Image:             pulumi.String("ubuntu-18-04-x64"),
/// 			Region:            pulumi.String(digitalocean.RegionSGP1),
/// 			Ipv6:              pulumi.Bool(true),
/// 			PrivateNetworking: pulumi.Bool(true),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitalocean.NewFloatingIp(ctx, "foobar", &digitalocean.FloatingIpArgs{
/// 			DropletId: foobar.ID().ToStringOutput().ApplyT(strconv.Atoi).(pulumi.IntOutput),
/// 			Region:    foobar.Region,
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
///     digitalocean = {
///       source = "pulumi/digitalocean"
///     }
///   }
/// }
///
/// resource "digitalocean_droplet" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name               = "baz"
///   size               = "s-1vcpu-1gb"
///   image              = "ubuntu-18-04-x64"
///   region             = "sgp1"
///   ipv6               = true
///   private_networking = true
/// }
/// resource "digitalocean_floating_ip" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   droplet_id = digitalocean_droplet.foobar.id
///   region     = digitalocean_droplet.foobar.region
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.Droplet;
/// import com.pulumi.digitalocean.DropletArgs;
/// import com.pulumi.digitalocean.FloatingIp;
/// import com.pulumi.digitalocean.FloatingIpArgs;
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
///         var foobar = new Droplet("foobar", DropletArgs.builder()
///             .name("baz")
///             .size(com.pulumi.digitalocean.enums.DropletSlug.DropletS1VCPU1GB)
///             .image("ubuntu-18-04-x64")
///             .region(com.pulumi.digitalocean.enums.Region.SGP1)
///             .ipv6(true)
///             .privateNetworking(true)
///             .build());
///
///         var foobarFloatingIp = new FloatingIp("foobarFloatingIp", FloatingIpArgs.builder()
///             .dropletId(foobar.id())
///             .region(foobar.region())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   foobar:
///     type: digitalocean:Droplet
///     properties:
///       name: baz
///       size: s-1vcpu-1gb
///       image: ubuntu-18-04-x64
///       region: sgp1
///       ipv6: true
///       privateNetworking: true
///   foobarFloatingIp:
///     type: digitalocean:FloatingIp
///     name: foobar
///     properties:
///       dropletId: ${foobar.id}
///       region: ${foobar.region}
/// ```
///
///
/// ## Import
///
/// Floating IPs can be imported using the `ip`, e.g.
///
/// ```sh
/// $ pulumi import digitalocean:index/floatingIp:FloatingIp myip 192.168.0.1
/// ```
class FloatingIp extends pulumi.CustomResource {
  /// The ID of Droplet that the Floating IP will be assigned to.
  late final pulumi.Output<int?> dropletId;
  /// The uniform resource name of the floating ip
  late final pulumi.Output<String> floatingIpUrn;
  /// The IP Address of the resource
  late final pulumi.Output<String> ipAddress;
  /// The region that the Floating IP is reserved to.
  late final pulumi.Output<String> region;

  /// Creates a new [FloatingIp].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FloatingIp]. {@macro pulumi_index_floating_ip_floating_ip_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FloatingIp(
    String name, {
    FloatingIpArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'digitalocean:index/floatingIp:FloatingIp',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '4.88.0').merge(options),
        ) {
    dropletId = registerOutput<int?>('dropletId');
    floatingIpUrn = registerOutput<String>('floatingIpUrn');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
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
          'digitalocean:index/floatingIp:FloatingIp',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    dropletId = registerOutput<int?>('dropletId');
    floatingIpUrn = registerOutput<String>('floatingIpUrn');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [FloatingIp] resource.
  FloatingIp.reference(String urn)
    : super(
        'digitalocean:index/floatingIp:FloatingIp',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    dropletId = registerOutput<int?>('dropletId');
    floatingIpUrn = registerOutput<String>('floatingIpUrn');
    ipAddress = registerOutput<String>('ipAddress');
    region = registerOutput<String>('region');
  }
}
