import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_args.dart';
import 'get_endpoint_result.dart';
import 'get_registration_code_args.dart';
import 'get_registration_code_result.dart';

/// Returns a unique endpoint specific to the AWS account making the call.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
/// import * as kubernetes from "@pulumi/kubernetes";
///
/// const example = aws.iot.getEndpoint({});
/// const agent = new kubernetes.index.Pod("agent", {
///     metadata: [{
///         name: "my-device",
///     }],
///     spec: [{
///         container: [{
///             env: [{
///                 name: "IOT_ENDPOINT",
///                 value: example.endpointAddress,
///             }],
///             image: "gcr.io/my-project/image-name",
///             name: "image-name",
///         }],
///     }],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
/// import pulumi_kubernetes as kubernetes
///
/// example = aws.iot.get_endpoint()
/// agent = kubernetes.Pod("agent",
///     metadata=[{
///         name: my-device,
///     }],
///     spec=[{
///         container: [{
///             env: [{
///                 name: IOT_ENDPOINT,
///                 value: example.endpoint_address,
///             }],
///             image: gcr.io/my-project/image-name,
///             name: image-name,
///         }],
///     }])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
/// using Kubernetes = Pulumi.Kubernetes;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.Iot.GetEndpoint.Invoke();
///
///     var agent = new Kubernetes.Pod("agent", new()
///     {
///         Metadata = new[]
///         {
///
///             {
///                 { "name", "my-device" },
///             },
///         },
///         Spec = new[]
///         {
///
///             {
///                 { "container", new[]
///                 {
///
///                     {
///                         { "env", new[]
///                         {
///
///                             {
///                                 { "name", "IOT_ENDPOINT" },
///                                 { "value", example.Apply(getEndpointResult => getEndpointResult.EndpointAddress) },
///                             },
///                         } },
///                         { "image", "gcr.io/my-project/image-name" },
///                         { "name", "image-name" },
///                     },
///                 } },
///             },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iot"
/// 	"github.com/pulumi/pulumi-kubernetes/sdk/v4/go/kubernetes"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := iot.GetEndpoint(ctx, &iot.GetEndpointArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = kubernetes.NewPod(ctx, "agent", &kubernetes.PodArgs{
/// 			Metadata: []map[string]string{
/// 				{
/// 					"name": "my-device",
/// 				},
/// 			},
/// 			Spec: []map[string][]map[string]interface{}{
/// 				map[string][]map[string]interface{}{
/// 					"container": []map[string]interface{}{
/// 						map[string]interface{}{
/// 							"env": []map[string]interface{}{
/// 								map[string]interface{}{
/// 									"name":  "IOT_ENDPOINT",
/// 									"value": example.EndpointAddress,
/// 								},
/// 							},
/// 							"image": "gcr.io/my-project/image-name",
/// 							"name":  "image-name",
/// 						},
/// 					},
/// 				},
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
///     aws = {
///       source = "pulumi/aws"
///     }
///     kubernetes = {
///       source = "pulumi/kubernetes"
///     }
///   }
/// }
///
/// data "aws_iot_endpoint" "example" {
/// }
///
/// resource "kubernetes_pod" "agent" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   metadata = [{
///     "name" = "my-device"
///   }]
///   spec = [{
///     "container" = [{
///       "env" = [{
///         "name"  = "IOT_ENDPOINT"
///         "value" = data.aws_iot_endpoint.example.endpoint_address
///       }]
///       "image" = "gcr.io/my-project/image-name"
///       "name"  = "image-name"
///     }]
///   }]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iot.IotFunctions;
/// import com.pulumi.aws.iot.inputs.GetEndpointArgs;
/// import com.pulumi.kubernetes.Pod;
/// import com.pulumi.kubernetes.PodArgs;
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
///         final var example = IotFunctions.getEndpoint(GetEndpointArgs.builder()
///             .build());
///
///         var agent = new Pod("agent", PodArgs.builder()
///             .metadata(Arrays.asList(Map.of("name", "my-device")))
///             .spec(Arrays.asList(Map.of("container", Arrays.asList(Map.ofEntries(
///                 Map.entry("env", Arrays.asList(Map.ofEntries(
///                     Map.entry("name", "IOT_ENDPOINT"),
///                     Map.entry("value", example.endpointAddress())
///                 ))),
///                 Map.entry("image", "gcr.io/my-project/image-name"),
///                 Map.entry("name", "image-name")
///             )))))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   agent:
///     type: kubernetes:Pod
///     properties:
///       metadata:
///         - name: my-device
///       spec:
///         - container:
///             - env:
///                 - name: IOT_ENDPOINT
///                   value: ${example.endpointAddress}
///               image: gcr.io/my-project/image-name
///               name: image-name
/// variables:
///   example:
///     fn::invoke:
///       function: aws:iot:getEndpoint
///       arguments: {}
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_iot_get_endpoint_get_endpoint_args_doc}
/// [options] Invoke options controlling this call.
Future<GetEndpointResult> getEndpoint(
  GetEndpointArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:iot/getEndpoint:getEndpoint',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetEndpointResult.fromMap(result);
}

pulumi.Output<GetEndpointResult> getEndpointOutput(
  GetEndpointArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:iot/getEndpoint:getEndpoint',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetEndpointResult.fromMap);
}

/// Gets a registration code used to register a CA certificate with AWS IoT.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
/// import * as tls from "@pulumi/tls";
///
/// const example = aws.iot.getRegistrationCode({});
/// const verification = new tls.PrivateKey("verification", {algorithm: "RSA"});
/// const verificationCertRequest = new tls.CertRequest("verification", {
///     subject: [{
///         commonName: example.then(example => example.registrationCode),
///     }],
///     keyAlgorithm: "RSA",
///     privateKeyPem: verification.privateKeyPem,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
/// import pulumi_tls as tls
///
/// example = aws.iot.get_registration_code()
/// verification = tls.PrivateKey("verification", algorithm="RSA")
/// verification_cert_request = tls.CertRequest("verification",
///     subject=[{
///         "commonName": example.registration_code,
///     }],
///     key_algorithm="RSA",
///     private_key_pem=verification.private_key_pem)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
/// using Tls = Pulumi.Tls;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.Iot.GetRegistrationCode.Invoke();
///
///     var verification = new Tls.PrivateKey("verification", new()
///     {
///         Algorithm = "RSA",
///     });
///
///     var verificationCertRequest = new Tls.CertRequest("verification", new()
///     {
///         Subject = new[]
///         {
///
///             {
///                 { "commonName", example.Apply(getRegistrationCodeResult => getRegistrationCodeResult.RegistrationCode) },
///             },
///         },
///         KeyAlgorithm = "RSA",
///         PrivateKeyPem = verification.PrivateKeyPem,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/iot"
/// 	"github.com/pulumi/pulumi-tls/sdk/v5/go/tls"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := iot.GetRegistrationCode(ctx, &iot.GetRegistrationCodeArgs{}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		verification, err := tls.NewPrivateKey(ctx, "verification", &tls.PrivateKeyArgs{
/// 			Algorithm: pulumi.String("RSA"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = tls.NewCertRequest(ctx, "verification", &tls.CertRequestArgs{
/// 			Subject: tls.CertRequestSubjectArgs{
/// 				map[string]interface{}{
/// 					"commonName": example.RegistrationCode,
/// 				},
/// 			},
/// 			KeyAlgorithm:  "RSA",
/// 			PrivateKeyPem: verification.PrivateKeyPem,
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
///     tls = {
///       source = "pulumi/tls"
///     }
///   }
/// }
///
/// data "aws_iot_registration_code" "example" {
/// }
///
/// resource "tls_private_key" "verification" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   algorithm = "RSA"
/// }
/// resource "tls_cert_request" "verification" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   subject {
///     common_name = data.aws_iot_registration_code.example.registration_code
///   }
///   key_algorithm   = "RSA"
///   private_key_pem = tls_private_key.verification.private_key_pem
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.iot.IotFunctions;
/// import com.pulumi.aws.iot.inputs.GetRegistrationCodeArgs;
/// import com.pulumi.tls.PrivateKey;
/// import com.pulumi.tls.PrivateKeyArgs;
/// import com.pulumi.tls.CertRequest;
/// import com.pulumi.tls.CertRequestArgs;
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
///         final var example = IotFunctions.getRegistrationCode(GetRegistrationCodeArgs.builder()
///             .build());
///
///         var verification = new PrivateKey("verification", PrivateKeyArgs.builder()
///             .algorithm("RSA")
///             .build());
///
///         var verificationCertRequest = new CertRequest("verificationCertRequest", CertRequestArgs.builder()
///             .subject(com.pulumi.tls.inputs.CertRequestSubjectArgs.builder()
///                 .commonName(example.registrationCode())
///                 .build())
///             .keyAlgorithm("RSA")
///             .privateKeyPem(verification.privateKeyPem())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   verification:
///     type: tls:PrivateKey
///     properties:
///       algorithm: RSA
///   verificationCertRequest:
///     type: tls:CertRequest
///     name: verification
///     properties:
///       subject:
///         - commonName: ${example.registrationCode}
///       keyAlgorithm: RSA
///       privateKeyPem: ${verification.privateKeyPem}
/// variables:
///   example:
///     fn::invoke:
///       function: aws:iot:getRegistrationCode
///       arguments: {}
/// ```
/// [args] Arguments passed to this invoke. {@macro pulumi_iot_get_registration_code_get_registration_code_args_doc}
/// [options] Invoke options controlling this call.
Future<GetRegistrationCodeResult> getRegistrationCode(
  GetRegistrationCodeArgs args, {
  pulumi.InvokeOptions? options,
}) async {
  final deployment = pulumi.Deployment.instance;
  final result = await deployment.invoke<Map<String, dynamic>>(
    'aws:iot/getRegistrationCode:getRegistrationCode',
    args.toMap(),
    options: pulumi.toDeploymentInvokeOptions(options),
  );
  return GetRegistrationCodeResult.fromMap(result);
}

pulumi.Output<GetRegistrationCodeResult> getRegistrationCodeOutput(
  GetRegistrationCodeArgs args, {
  pulumi.InvokeOutputOptions? options,
}) {
  return pulumi
      .invokeOutput<Map<String, dynamic>>(
        'aws:iot/getRegistrationCode:getRegistrationCode',
        pulumi.Input.mapToInputs(args.toMap()),
        options: options,
      )
      .apply(GetRegistrationCodeResult.fromMap);
}
