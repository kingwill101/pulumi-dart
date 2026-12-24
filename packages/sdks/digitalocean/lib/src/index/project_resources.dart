import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_resources_args.dart';
import 'project_resources_state.dart';

/// Assign resources to a DigitalOcean Project. This is useful if you need to assign resources
/// managed in Terraform to a DigitalOcean Project managed outside of Terraform.
///
/// The following resource types can be associated with a project:
///
/// * App Platform Apps
/// * Database Clusters
/// * Domains
/// * Droplets
/// * Floating IPs
/// * Kubernetes Clusters
/// * Load Balancers
/// * Spaces Buckets
/// * Volumes
///
/// ## Example Usage
///
/// The following example assigns a droplet to a Project managed outside of Terraform:
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as digitalocean from "@pulumi/digitalocean";
///
/// const playground = digitalocean.getProject({
///     name: "playground",
/// });
/// const foobar = new digitalocean.Droplet("foobar", {
///     name: "example",
///     size: digitalocean.DropletSlug.DropletS1VCPU1GB,
///     image: "ubuntu-22-04-x64",
///     region: digitalocean.Region.NYC3,
/// });
/// const barfoo = new digitalocean.ProjectResources("barfoo", {
///     project: playground.then(playground => playground.id),
///     resources: [foobar.dropletUrn],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_digitalocean as digitalocean
///
/// playground = digitalocean.get_project(name="playground")
/// foobar = digitalocean.Droplet("foobar",
///     name="example",
///     size=digitalocean.DropletSlug.DROPLET_S1_VCPU1_GB,
///     image="ubuntu-22-04-x64",
///     region=digitalocean.Region.NYC3)
/// barfoo = digitalocean.ProjectResources("barfoo",
///     project=playground.id,
///     resources=[foobar.droplet_urn])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using DigitalOcean = Pulumi.DigitalOcean;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var playground = DigitalOcean.GetProject.Invoke(new()
///     {
///         Name = "playground",
///     });
///
///     var foobar = new DigitalOcean.Droplet("foobar", new()
///     {
///         Name = "example",
///         Size = DigitalOcean.DropletSlug.DropletS1VCPU1GB,
///         Image = "ubuntu-22-04-x64",
///         Region = DigitalOcean.Region.NYC3,
///     });
///
///     var barfoo = new DigitalOcean.ProjectResources("barfoo", new()
///     {
///         Project = playground.Apply(getProjectResult => getProjectResult.Id),
///         Resources = new[]
///         {
///             foobar.DropletUrn,
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-digitalocean/sdk/v4/go/digitalocean"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		playground, err := digitalocean.GetProject(ctx, &digitalocean.LookupProjectArgs{
/// 			Name: pulumi.StringRef("playground"),
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		foobar, err := digitalocean.NewDroplet(ctx, "foobar", &digitalocean.DropletArgs{
/// 			Name:   pulumi.String("example"),
/// 			Size:   pulumi.String(digitalocean.DropletSlugDropletS1VCPU1GB),
/// 			Image:  pulumi.String("ubuntu-22-04-x64"),
/// 			Region: pulumi.String(digitalocean.RegionNYC3),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = digitalocean.NewProjectResources(ctx, "barfoo", &digitalocean.ProjectResourcesArgs{
/// 			Project: pulumi.String(playground.Id),
/// 			Resources: pulumi.StringArray{
/// 				foobar.DropletUrn,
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
///     digitalocean = {
///       source = "pulumi/digitalocean"
///     }
///   }
/// }
///
/// data "digitalocean_project" "playground" {
///   name = "playground"
/// }
///
/// resource "digitalocean_droplet" "foobar" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name   = "example"
///   size   = "s-1vcpu-1gb"
///   image  = "ubuntu-22-04-x64"
///   region = "nyc3"
/// }
/// resource "digitalocean_project_resources" "barfoo" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   project   = data.digitalocean_project.playground.id
///   resources = [digitalocean_droplet.foobar.urn]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.digitalocean.DigitaloceanFunctions;
/// import com.pulumi.digitalocean.inputs.GetProjectArgs;
/// import com.pulumi.digitalocean.Droplet;
/// import com.pulumi.digitalocean.DropletArgs;
/// import com.pulumi.digitalocean.ProjectResources;
/// import com.pulumi.digitalocean.ProjectResourcesArgs;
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
///         final var playground = DigitaloceanFunctions.getProject(GetProjectArgs.builder()
///             .name("playground")
///             .build());
///
///         var foobar = new Droplet("foobar", DropletArgs.builder()
///             .name("example")
///             .size(com.pulumi.digitalocean.enums.DropletSlug.DropletS1VCPU1GB)
///             .image("ubuntu-22-04-x64")
///             .region(com.pulumi.digitalocean.enums.Region.NYC3)
///             .build());
///
///         var barfoo = new ProjectResources("barfoo", ProjectResourcesArgs.builder()
///             .project(playground.id())
///             .resources(foobar.dropletUrn())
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
///       name: example
///       size: s-1vcpu-1gb
///       image: ubuntu-22-04-x64
///       region: nyc3
///   barfoo:
///     type: digitalocean:ProjectResources
///     properties:
///       project: ${playground.id}
///       resources:
///         - ${foobar.dropletUrn}
/// variables:
///   playground:
///     fn::invoke:
///       function: digitalocean:getProject
///       arguments:
///         name: playground
/// ```
///
///
/// ## Import
///
/// Importing this resource is not supported.
class ProjectResources extends pulumi.CustomResource {
  /// the ID of the project
  late final pulumi.Output<String> project;

  /// a list of uniform resource names (URNs) for the resources associated with the project
  late final pulumi.Output<List<String>> resources;

  /// Creates a new [ProjectResources].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectResources]. {@macro pulumi_index_project_resources_project_resources_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectResources(
    String name, {
    ProjectResourcesArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/projectResources:ProjectResources',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '4.89.0').merge(options),
       ) {
    project = registerOutput<String>('project');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [ProjectResources] resource's state with the given [name] and [id].
  static ProjectResources get(
    String name,
    pulumi.Input<String> id, {
    ProjectResourcesState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectResources._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectResources._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'digitalocean:index/projectResources:ProjectResources',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    project = registerOutput<String>('project');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [ProjectResources] resource.
  ProjectResources.reference(String urn)
    : super(
        'digitalocean:index/projectResources:ProjectResources',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    project = registerOutput<String>('project');
    resources = registerOutput<List<String>>(
      'resources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
