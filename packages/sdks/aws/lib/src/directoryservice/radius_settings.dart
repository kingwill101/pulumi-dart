import 'package:pulumi/pulumi.dart' as pulumi;

import 'radius_settings_args.dart';
import 'radius_settings_state.dart';

/// Manages a directory's multi-factor authentication (MFA) using a Remote Authentication Dial In User Service (RADIUS) server.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.directoryservice.RadiusSettings("example", {
///     directoryId: exampleAwsDirectoryServiceDirectory.id,
///     authenticationProtocol: "PAP",
///     displayLabel: "example",
///     radiusPort: 1812,
///     radiusRetries: 4,
///     radiusServers: ["10.0.1.5"],
///     radiusTimeout: 1,
///     sharedSecret: "12345678",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.directoryservice.RadiusSettings("example",
///     directory_id=example_aws_directory_service_directory["id"],
///     authentication_protocol="PAP",
///     display_label="example",
///     radius_port=1812,
///     radius_retries=4,
///     radius_servers=["10.0.1.5"],
///     radius_timeout=1,
///     shared_secret="12345678")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.DirectoryService.RadiusSettings("example", new()
///     {
///         DirectoryId = exampleAwsDirectoryServiceDirectory.Id,
///         AuthenticationProtocol = "PAP",
///         DisplayLabel = "example",
///         RadiusPort = 1812,
///         RadiusRetries = 4,
///         RadiusServers = new[]
///         {
///             "10.0.1.5",
///         },
///         RadiusTimeout = 1,
///         SharedSecret = "12345678",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/directoryservice"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := directoryservice.NewRadiusSettings(ctx, "example", &directoryservice.RadiusSettingsArgs{
/// 			DirectoryId:            pulumi.Any(exampleAwsDirectoryServiceDirectory.Id),
/// 			AuthenticationProtocol: pulumi.String("PAP"),
/// 			DisplayLabel:           pulumi.String("example"),
/// 			RadiusPort:             pulumi.Int(1812),
/// 			RadiusRetries:          pulumi.Int(4),
/// 			RadiusServers: pulumi.StringArray{
/// 				pulumi.String("10.0.1.5"),
/// 			},
/// 			RadiusTimeout: pulumi.Int(1),
/// 			SharedSecret:  pulumi.String("12345678"),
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
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_directoryservice_radius_settings" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   directory_id            = exampleAwsDirectoryServiceDirectory.id
///   authentication_protocol = "PAP"
///   display_label           = "example"
///   radius_port             = 1812
///   radius_retries          = 4
///   radius_servers          = ["10.0.1.5"]
///   radius_timeout          = 1
///   shared_secret           = "12345678"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.directoryservice.RadiusSettings;
/// import com.pulumi.aws.directoryservice.RadiusSettingsArgs;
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
///         var example = new RadiusSettings("example", RadiusSettingsArgs.builder()
///             .directoryId(exampleAwsDirectoryServiceDirectory.get("id"))
///             .authenticationProtocol("PAP")
///             .displayLabel("example")
///             .radiusPort(1812)
///             .radiusRetries(4)
///             .radiusServers("10.0.1.5")
///             .radiusTimeout(1)
///             .sharedSecret("12345678")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:directoryservice:RadiusSettings
///     properties:
///       directoryId: ${exampleAwsDirectoryServiceDirectory.id}
///       authenticationProtocol: PAP
///       displayLabel: example
///       radiusPort: 1812
///       radiusRetries: 4
///       radiusServers:
///         - 10.0.1.5
///       radiusTimeout: 1
///       sharedSecret: '12345678'
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import RADIUS settings using the directory ID. For example:
///
/// ```sh
/// $ pulumi import aws:directoryservice/radiusSettings:RadiusSettings example d-926724cf57
/// ```
class RadiusSettings extends pulumi.CustomResource {
  /// The protocol specified for your RADIUS endpoints. Valid values: `PAP`, `CHAP`, `MS-CHAPv1`, `MS-CHAPv2`.
  late final pulumi.Output<String> authenticationProtocol;

  /// The identifier of the directory for which you want to manager RADIUS settings.
  late final pulumi.Output<String> directoryId;

  /// Display label.
  late final pulumi.Output<String> displayLabel;

  /// The port that your RADIUS server is using for communications. Your self-managed network must allow inbound traffic over this port from the AWS Directory Service servers.
  late final pulumi.Output<int> radiusPort;

  /// The maximum number of times that communication with the RADIUS server is attempted. Minimum value of `0`. Maximum value of `10`.
  late final pulumi.Output<int> radiusRetries;

  /// An array of strings that contains the fully qualified domain name (FQDN) or IP addresses of the RADIUS server endpoints, or the FQDN or IP addresses of your RADIUS server load balancer.
  late final pulumi.Output<List<String>> radiusServers;

  /// The amount of time, in seconds, to wait for the RADIUS server to respond. Minimum value of `1`. Maximum value of `50`.
  late final pulumi.Output<int> radiusTimeout;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Required for enabling RADIUS on the directory.
  late final pulumi.Output<String> sharedSecret;

  /// Not currently used.
  late final pulumi.Output<bool?> useSameUsername;

  /// Creates a new [RadiusSettings].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RadiusSettings]. {@macro pulumi_directoryservice_radius_settings_radius_settings_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RadiusSettings(
    String name, {
    RadiusSettingsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:directoryservice/radiusSettings:RadiusSettings',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
         additionalSecretOutputs: const ['sharedSecret'],
       ) {
    authenticationProtocol = registerOutput<String>('authenticationProtocol');
    directoryId = registerOutput<String>('directoryId');
    displayLabel = registerOutput<String>('displayLabel');
    radiusPort = registerOutput<int>('radiusPort');
    radiusRetries = registerOutput<int>('radiusRetries');
    radiusServers = registerOutput<List<String>>(
      'radiusServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    radiusTimeout = registerOutput<int>('radiusTimeout');
    region = registerOutput<String>('region');
    sharedSecret = registerOutput<String>('sharedSecret', isSecret: true);
    useSameUsername = registerOutput<bool?>('useSameUsername');
  }

  /// Gets an existing [RadiusSettings] resource's state with the given [name] and [id].
  static RadiusSettings get(
    String name,
    pulumi.Input<String> id, {
    RadiusSettingsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RadiusSettings._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RadiusSettings._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:directoryservice/radiusSettings:RadiusSettings',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authenticationProtocol = registerOutput<String>('authenticationProtocol');
    directoryId = registerOutput<String>('directoryId');
    displayLabel = registerOutput<String>('displayLabel');
    radiusPort = registerOutput<int>('radiusPort');
    radiusRetries = registerOutput<int>('radiusRetries');
    radiusServers = registerOutput<List<String>>(
      'radiusServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    radiusTimeout = registerOutput<int>('radiusTimeout');
    region = registerOutput<String>('region');
    sharedSecret = registerOutput<String>('sharedSecret', isSecret: true);
    useSameUsername = registerOutput<bool?>('useSameUsername');
  }

  /// Creates a typed reference to an existing [RadiusSettings] resource.
  RadiusSettings.reference(String urn)
    : super(
        'aws:directoryservice/radiusSettings:RadiusSettings',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['sharedSecret'],
        isResourceReference: true,
      ) {
    authenticationProtocol = registerOutput<String>('authenticationProtocol');
    directoryId = registerOutput<String>('directoryId');
    displayLabel = registerOutput<String>('displayLabel');
    radiusPort = registerOutput<int>('radiusPort');
    radiusRetries = registerOutput<int>('radiusRetries');
    radiusServers = registerOutput<List<String>>(
      'radiusServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    radiusTimeout = registerOutput<int>('radiusTimeout');
    region = registerOutput<String>('region');
    sharedSecret = registerOutput<String>('sharedSecret', isSecret: true);
    useSameUsername = registerOutput<bool?>('useSameUsername');
  }
}
