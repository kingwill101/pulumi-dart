import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_args.dart';
import 'get_instance_result.dart';

/// Get info about a Google Cloud Filestore instance.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as gcp from "@pulumi/gcp";
///
/// const myInstance = gcp.filestore.getInstance({
///     name: "my-filestore-instance",
/// });
/// export const instanceIpAddresses = myInstance.then(myInstance => myInstance.networks?.ipAddresses);
/// export const instanceConnectMode = myInstance.then(myInstance => myInstance.networks?.connectMode);
/// export const instanceFileShareName = myInstance.then(myInstance => myInstance.fileShares?.name);
/// ```
/// ```python
/// import pulumi
/// import pulumi_gcp as gcp
///
/// my_instance = gcp.filestore.get_instance(name="my-filestore-instance")
/// pulumi.export("instanceIpAddresses", my_instance.networks.ip_addresses)
/// pulumi.export("instanceConnectMode", my_instance.networks.connect_mode)
/// pulumi.export("instanceFileShareName", my_instance.file_shares.name)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Gcp = Pulumi.Gcp;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var myInstance = Gcp.Filestore.GetInstance.Invoke(new()
///     {
///         Name = "my-filestore-instance",
///     });
///
///     return new Dictionary<string, object?>
///     {
///         ["instanceIpAddresses"] = myInstance.Apply(getInstanceResult => getInstanceResult.Networks?.IpAddresses),
///         ["instanceConnectMode"] = myInstance.Apply(getInstanceResult => getInstanceResult.Networks?.ConnectMode),
///         ["instanceFileShareName"] = myInstance.Apply(getInstanceResult => getInstanceResult.FileShares?.Name),
///     };
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-gcp/sdk/v10/go/gcp/filestore"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		myInstance, err := filestore.LookupInstance(ctx, &filestore.LookupInstanceArgs{
/// 			Name: "my-filestore-instance",
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		ctx.Export("instanceIpAddresses", myInstance.Networks.IpAddresses)
/// 		ctx.Export("instanceConnectMode", myInstance.Networks.ConnectMode)
/// 		ctx.Export("instanceFileShareName", myInstance.FileShares.Name)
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
/// data "gcp_filestore_instance" "myInstance" {
///   name = "my-filestore-instance"
/// }
///
/// output "instanceIpAddresses" {
///   value = data.gcp_filestore_instance.myInstance.networks.ipAddresses
/// }
/// output "instanceConnectMode" {
///   value = data.gcp_filestore_instance.myInstance.networks.connectMode
/// }
/// output "instanceFileShareName" {
///   value = data.gcp_filestore_instance.myInstance.file_shares.name
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.gcp.filestore.FilestoreFunctions;
/// import com.pulumi.gcp.filestore.inputs.GetInstanceArgs;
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
///         final var myInstance = FilestoreFunctions.getInstance(GetInstanceArgs.builder()
///             .name("my-filestore-instance")
///             .build());
///
///         ctx.export("instanceIpAddresses", myInstance.networks().ipAddresses());
///         ctx.export("instanceConnectMode", myInstance.networks().connectMode());
///         ctx.export("instanceFileShareName", myInstance.fileShares().name());
///     }
/// }
/// ```
/// ```yaml
/// variables:
///   myInstance:
///     fn::invoke:
///       function: gcp:filestore:getInstance
///       arguments:
///         name: my-filestore-instance
/// outputs:
///   instanceIpAddresses: ${myInstance.networks.ipAddresses}
///   instanceConnectMode: ${myInstance.networks.connectMode}
///   instanceFileShareName: ${myInstance.fileShares.name}
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_filestore_get_instance_get_instance_args_doc}
/// [options] Invoke options controlling this call.
Future<GetInstanceResult> getInstance(
  GetInstanceArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'gcp:filestore/getInstance:getInstance',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetInstanceResult.fromMap(result);
}

pulumi.Output<GetInstanceResult> getInstanceOutput(
  GetInstanceArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'gcp:filestore/getInstance:getInstance',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetInstanceResult.fromMap);
}
