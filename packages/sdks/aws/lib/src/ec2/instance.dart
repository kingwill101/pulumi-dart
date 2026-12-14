import 'package:pulumi/pulumi.dart' as pulumi;
import 'instance_args.dart';
import 'instance_capacity_reservation_specification.dart';
import 'instance_cpu_options.dart';
import 'instance_credit_specification.dart';
import 'instance_ebs_block_device.dart';
import 'instance_enclave_options.dart';
import 'instance_ephemeral_block_device.dart';
import 'instance_instance_market_options.dart';
import 'instance_launch_template.dart';
import 'instance_maintenance_options.dart';
import 'instance_metadata_options.dart';
import 'instance_network_interface.dart';
import 'instance_primary_network_interface.dart';
import 'instance_private_dns_name_options.dart';
import 'instance_root_block_device.dart';
import 'instance_secondary_network_interface.dart';
import 'instance_state.dart';

/// Provides an EC2 instance resource. This allows instances to be created, updated, and deleted.
///
/// ## Example Usage
///
/// ### Basic example using AMI lookup
///
/// Using a data source
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const ubuntu = aws.ec2.getAmi({
///     filters: [
///         {
///             name: "name",
///             values: ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"],
///         },
///         {
///             name: "virtualization-type",
///             values: ["hvm"],
///         },
///     ],
///     mostRecent: true,
///     owners: ["099720109477"],
/// });
/// const example = new aws.ec2.Instance("example", {
///     ami: ubuntu.then(ubuntu => ubuntu.id),
///     instanceType: aws.ec2.InstanceType.T3_Micro,
///     tags: {
///         Name: "HelloWorld",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// ubuntu = aws.ec2.get_ami(filters=[
///         {
///             "name": "name",
///             "values": ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"],
///         },
///         {
///             "name": "virtualization-type",
///             "values": ["hvm"],
///         },
///     ],
///     most_recent=True,
///     owners=["099720109477"])
/// example = aws.ec2.Instance("example",
///     ami=ubuntu.id,
///     instance_type=aws.ec2.InstanceType.T3_MICRO,
///     tags={
///         "Name": "HelloWorld",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var ubuntu = Aws.Ec2.GetAmi.Invoke(new()
///     {
///         Filters = new[]
///         {
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "name",
///                 Values = new[]
///                 {
///                     "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*",
///                 },
///             },
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "virtualization-type",
///                 Values = new[]
///                 {
///                     "hvm",
///                 },
///             },
///         },
///         MostRecent = true,
///         Owners = new[]
///         {
///             "099720109477",
///         },
///     });
///
///     var example = new Aws.Ec2.Instance("example", new()
///     {
///         Ami = ubuntu.Apply(getAmiResult => getAmiResult.Id),
///         InstanceType = Aws.Ec2.InstanceType.T3_Micro,
///         Tags =
///         {
///             { "Name", "HelloWorld" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		ubuntu, err := ec2.LookupAmi(ctx, &ec2.LookupAmiArgs{
/// 			Filters: []ec2.GetAmiFilter{
/// 				{
/// 					Name: "name",
/// 					Values: []string{
/// 						"ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*",
/// 					},
/// 				},
/// 				{
/// 					Name: "virtualization-type",
/// 					Values: []string{
/// 						"hvm",
/// 					},
/// 				},
/// 			},
/// 			MostRecent: pulumi.BoolRef(true),
/// 			Owners: []string{
/// 				"099720109477",
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewInstance(ctx, "example", &ec2.InstanceArgs{
/// 			Ami:          pulumi.String(ubuntu.Id),
/// 			InstanceType: pulumi.String(ec2.InstanceType_T3_Micro),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("HelloWorld"),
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
///   }
/// }
///
/// data "aws_ec2_ami" "ubuntu" {
///   filters {
///     name   = "name"
///     values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
///   }
///   filters {
///     name   = "virtualization-type"
///     values = ["hvm"]
///   }
///   most_recent = true
///   owners      = ["099720109477"]
/// }
///
/// # Canonical
/// resource "aws_ec2_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ami           = data.aws_ec2_ami.ubuntu.id
///   instance_type = "t3.micro"
///   tags = {
///     "Name" = "HelloWorld"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Ec2Functions;
/// import com.pulumi.aws.ec2.inputs.GetAmiArgs;
/// import com.pulumi.aws.ec2.inputs.GetAmiFilterArgs;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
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
///         final var ubuntu = Ec2Functions.getAmi(GetAmiArgs.builder()
///             .filters(
///                 GetAmiFilterArgs.builder()
///                     .name("name")
///                     .values("ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*")
///                     .build(),
///                 GetAmiFilterArgs.builder()
///                     .name("virtualization-type")
///                     .values("hvm")
///                     .build())
///             .mostRecent(true)
///             .owners("099720109477")
///             .build());
///
///         var example = new Instance("example", InstanceArgs.builder()
///             .ami(ubuntu.id())
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.T3_Micro)
///             .tags(Map.of("Name", "HelloWorld"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:Instance
///     properties:
///       ami: ${ubuntu.id}
///       instanceType: t3.micro
///       tags:
///         Name: HelloWorld
/// variables:
///   ubuntu:
///     fn::invoke:
///       function: aws:ec2:getAmi
///       arguments:
///         filters:
///           - name: name
///             values:
///               - ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*
///           - name: virtualization-type
///             values:
///               - hvm
///         mostRecent: true
///         owners:
///           - '099720109477'
/// ```
///
///
/// Using AWS Systems Manager Parameter Store
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2.Instance("example", {
///     ami: "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64",
///     instanceType: aws.ec2.InstanceType.T3_Micro,
///     tags: {
///         Name: "HelloWorld",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.Instance("example",
///     ami="resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64",
///     instance_type=aws.ec2.InstanceType.T3_MICRO,
///     tags={
///         "Name": "HelloWorld",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2.Instance("example", new()
///     {
///         Ami = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64",
///         InstanceType = Aws.Ec2.InstanceType.T3_Micro,
///         Tags =
///         {
///             { "Name", "HelloWorld" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ec2.NewInstance(ctx, "example", &ec2.InstanceArgs{
/// 			Ami:          pulumi.String("resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"),
/// 			InstanceType: pulumi.String(ec2.InstanceType_T3_Micro),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("HelloWorld"),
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
///   }
/// }
///
/// resource "aws_ec2_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
///   instance_type = "t3.micro"
///   tags = {
///     "Name" = "HelloWorld"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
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
///         var example = new Instance("example", InstanceArgs.builder()
///             .ami("resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64")
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.T3_Micro)
///             .tags(Map.of("Name", "HelloWorld"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:Instance
///     properties:
///       ami: resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64
///       instanceType: t3.micro
///       tags:
///         Name: HelloWorld
/// ```
///
///
/// ### Spot instance example
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = aws.ec2.getAmi({
///     filters: [
///         {
///             name: "architecture",
///             values: ["arm64"],
///         },
///         {
///             name: "name",
///             values: ["al2023-ami-2023*"],
///         },
///     ],
///     mostRecent: true,
///     owners: ["amazon"],
/// });
/// const exampleInstance = new aws.ec2.Instance("example", {
///     instanceMarketOptions: {
///         spotOptions: {
///             maxPrice: "0.0031",
///         },
///         marketType: "spot",
///     },
///     ami: example.then(example => example.id),
///     instanceType: aws.ec2.InstanceType.T4g_Nano,
///     tags: {
///         Name: "test-spot",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.get_ami(filters=[
///         {
///             "name": "architecture",
///             "values": ["arm64"],
///         },
///         {
///             "name": "name",
///             "values": ["al2023-ami-2023*"],
///         },
///     ],
///     most_recent=True,
///     owners=["amazon"])
/// example_instance = aws.ec2.Instance("example",
///     instance_market_options={
///         "spot_options": {
///             "max_price": "0.0031",
///         },
///         "market_type": "spot",
///     },
///     ami=example.id,
///     instance_type=aws.ec2.InstanceType.T4G_NANO,
///     tags={
///         "Name": "test-spot",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = Aws.Ec2.GetAmi.Invoke(new()
///     {
///         Filters = new[]
///         {
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "architecture",
///                 Values = new[]
///                 {
///                     "arm64",
///                 },
///             },
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "name",
///                 Values = new[]
///                 {
///                     "al2023-ami-2023*",
///                 },
///             },
///         },
///         MostRecent = true,
///         Owners = new[]
///         {
///             "amazon",
///         },
///     });
///
///     var exampleInstance = new Aws.Ec2.Instance("example", new()
///     {
///         InstanceMarketOptions = new Aws.Ec2.Inputs.InstanceInstanceMarketOptionsArgs
///         {
///             SpotOptions = new Aws.Ec2.Inputs.InstanceInstanceMarketOptionsSpotOptionsArgs
///             {
///                 MaxPrice = "0.0031",
///             },
///             MarketType = "spot",
///         },
///         Ami = example.Apply(getAmiResult => getAmiResult.Id),
///         InstanceType = Aws.Ec2.InstanceType.T4g_Nano,
///         Tags =
///         {
///             { "Name", "test-spot" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := ec2.LookupAmi(ctx, &ec2.LookupAmiArgs{
/// 			Filters: []ec2.GetAmiFilter{
/// 				{
/// 					Name: "architecture",
/// 					Values: []string{
/// 						"arm64",
/// 					},
/// 				},
/// 				{
/// 					Name: "name",
/// 					Values: []string{
/// 						"al2023-ami-2023*",
/// 					},
/// 				},
/// 			},
/// 			MostRecent: pulumi.BoolRef(true),
/// 			Owners: []string{
/// 				"amazon",
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewInstance(ctx, "example", &ec2.InstanceArgs{
/// 			InstanceMarketOptions: &ec2.InstanceInstanceMarketOptionsArgs{
/// 				SpotOptions: &ec2.InstanceInstanceMarketOptionsSpotOptionsArgs{
/// 					MaxPrice: pulumi.String("0.0031"),
/// 				},
/// 				MarketType: pulumi.String("spot"),
/// 			},
/// 			Ami:          pulumi.String(example.Id),
/// 			InstanceType: pulumi.String(ec2.InstanceType_T4g_Nano),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("test-spot"),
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
///   }
/// }
///
/// data "aws_ec2_ami" "example" {
///   filters {
///     name   = "architecture"
///     values = ["arm64"]
///   }
///   filters {
///     name   = "name"
///     values = ["al2023-ami-2023*"]
///   }
///   most_recent = true
///   owners      = ["amazon"]
/// }
///
/// resource "aws_ec2_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   instance_market_options = {
///     spot_options = {
///       max_price = 0.0031
///     }
///     market_type = "spot"
///   }
///   ami           = data.aws_ec2_ami.example.id
///   instance_type = "t4g.nano"
///   tags = {
///     "Name" = "test-spot"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Ec2Functions;
/// import com.pulumi.aws.ec2.inputs.GetAmiArgs;
/// import com.pulumi.aws.ec2.inputs.GetAmiFilterArgs;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
/// import com.pulumi.aws.ec2.inputs.InstanceInstanceMarketOptionsArgs;
/// import com.pulumi.aws.ec2.inputs.InstanceInstanceMarketOptionsSpotOptionsArgs;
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
///         final var example = Ec2Functions.getAmi(GetAmiArgs.builder()
///             .filters(
///                 GetAmiFilterArgs.builder()
///                     .name("architecture")
///                     .values("arm64")
///                     .build(),
///                 GetAmiFilterArgs.builder()
///                     .name("name")
///                     .values("al2023-ami-2023*")
///                     .build())
///             .mostRecent(true)
///             .owners("amazon")
///             .build());
///
///         var exampleInstance = new Instance("exampleInstance", InstanceArgs.builder()
///             .instanceMarketOptions(InstanceInstanceMarketOptionsArgs.builder()
///                 .spotOptions(InstanceInstanceMarketOptionsSpotOptionsArgs.builder()
///                     .maxPrice("0.0031")
///                     .build())
///                 .marketType("spot")
///                 .build())
///             .ami(example.id())
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.T4g_Nano)
///             .tags(Map.of("Name", "test-spot"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleInstance:
///     type: aws:ec2:Instance
///     name: example
///     properties:
///       instanceMarketOptions:
///         spotOptions:
///           maxPrice: 0.0031
///         marketType: spot
///       ami: ${example.id}
///       instanceType: t4g.nano
///       tags:
///         Name: test-spot
/// variables:
///   example:
///     fn::invoke:
///       function: aws:ec2:getAmi
///       arguments:
///         filters:
///           - name: architecture
///             values:
///               - arm64
///           - name: name
///             values:
///               - al2023-ami-2023*
///         mostRecent: true
///         owners:
///           - amazon
/// ```
///
///
/// ### Network and credit specification example
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const myVpc = new aws.ec2.Vpc("my_vpc", {
///     cidrBlock: "172.16.0.0/16",
///     tags: {
///         Name: "tf-example",
///     },
/// });
/// const mySubnet = new aws.ec2.Subnet("my_subnet", {
///     vpcId: myVpc.id,
///     cidrBlock: "172.16.10.0/24",
///     availabilityZone: "us-west-2a",
///     tags: {
///         Name: "tf-example",
///     },
/// });
/// const example = new aws.ec2.NetworkInterface("example", {
///     subnetId: mySubnet.id,
///     privateIps: ["172.16.10.100"],
///     tags: {
///         Name: "primary_network_interface",
///     },
/// });
/// const exampleInstance = new aws.ec2.Instance("example", {
///     primaryNetworkInterface: {
///         networkInterfaceId: example.id,
///     },
///     creditSpecification: {
///         cpuCredits: "unlimited",
///     },
///     ami: "ami-005e54dee72cc1d00",
///     instanceType: aws.ec2.InstanceType.T2_Micro,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// my_vpc = aws.ec2.Vpc("my_vpc",
///     cidr_block="172.16.0.0/16",
///     tags={
///         "Name": "tf-example",
///     })
/// my_subnet = aws.ec2.Subnet("my_subnet",
///     vpc_id=my_vpc.id,
///     cidr_block="172.16.10.0/24",
///     availability_zone="us-west-2a",
///     tags={
///         "Name": "tf-example",
///     })
/// example = aws.ec2.NetworkInterface("example",
///     subnet_id=my_subnet.id,
///     private_ips=["172.16.10.100"],
///     tags={
///         "Name": "primary_network_interface",
///     })
/// example_instance = aws.ec2.Instance("example",
///     primary_network_interface={
///         "network_interface_id": example.id,
///     },
///     credit_specification={
///         "cpu_credits": "unlimited",
///     },
///     ami="ami-005e54dee72cc1d00",
///     instance_type=aws.ec2.InstanceType.T2_MICRO)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var myVpc = new Aws.Ec2.Vpc("my_vpc", new()
///     {
///         CidrBlock = "172.16.0.0/16",
///         Tags =
///         {
///             { "Name", "tf-example" },
///         },
///     });
///
///     var mySubnet = new Aws.Ec2.Subnet("my_subnet", new()
///     {
///         VpcId = myVpc.Id,
///         CidrBlock = "172.16.10.0/24",
///         AvailabilityZone = "us-west-2a",
///         Tags =
///         {
///             { "Name", "tf-example" },
///         },
///     });
///
///     var example = new Aws.Ec2.NetworkInterface("example", new()
///     {
///         SubnetId = mySubnet.Id,
///         PrivateIps = new[]
///         {
///             "172.16.10.100",
///         },
///         Tags =
///         {
///             { "Name", "primary_network_interface" },
///         },
///     });
///
///     var exampleInstance = new Aws.Ec2.Instance("example", new()
///     {
///         PrimaryNetworkInterface = new Aws.Ec2.Inputs.InstancePrimaryNetworkInterfaceArgs
///         {
///             NetworkInterfaceId = example.Id,
///         },
///         CreditSpecification = new Aws.Ec2.Inputs.InstanceCreditSpecificationArgs
///         {
///             CpuCredits = "unlimited",
///         },
///         Ami = "ami-005e54dee72cc1d00",
///         InstanceType = Aws.Ec2.InstanceType.T2_Micro,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		myVpc, err := ec2.NewVpc(ctx, "my_vpc", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("172.16.0.0/16"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("tf-example"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		mySubnet, err := ec2.NewSubnet(ctx, "my_subnet", &ec2.SubnetArgs{
/// 			VpcId:            myVpc.ID(),
/// 			CidrBlock:        pulumi.String("172.16.10.0/24"),
/// 			AvailabilityZone: pulumi.String("us-west-2a"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("tf-example"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		example, err := ec2.NewNetworkInterface(ctx, "example", &ec2.NetworkInterfaceArgs{
/// 			SubnetId: mySubnet.ID(),
/// 			PrivateIps: pulumi.StringArray{
/// 				pulumi.String("172.16.10.100"),
/// 			},
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("primary_network_interface"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewInstance(ctx, "example", &ec2.InstanceArgs{
/// 			PrimaryNetworkInterface: &ec2.InstancePrimaryNetworkInterfaceArgs{
/// 				NetworkInterfaceId: example.ID(),
/// 			},
/// 			CreditSpecification: &ec2.InstanceCreditSpecificationArgs{
/// 				CpuCredits: pulumi.String("unlimited"),
/// 			},
/// 			Ami:          pulumi.String("ami-005e54dee72cc1d00"),
/// 			InstanceType: pulumi.String(ec2.InstanceType_T2_Micro),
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
/// resource "aws_ec2_vpc" "my_vpc" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "172.16.0.0/16"
///   tags = {
///     "Name" = "tf-example"
///   }
/// }
/// resource "aws_ec2_subnet" "my_subnet" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   vpc_id            = aws_ec2_vpc.my_vpc.id
///   cidr_block        = "172.16.10.0/24"
///   availability_zone = "us-west-2a"
///   tags = {
///     "Name" = "tf-example"
///   }
/// }
/// resource "aws_ec2_network_interface" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   subnet_id   = aws_ec2_subnet.my_subnet.id
///   private_ips = ["172.16.10.100"]
///   tags = {
///     "Name" = "primary_network_interface"
///   }
/// }
/// resource "aws_ec2_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   primary_network_interface = {
///     network_interface_id = aws_ec2_network_interface.example.id
///   }
///   credit_specification = {
///     cpu_credits = "unlimited"
///   }
///   ami           = "ami-005e54dee72cc1d00"
///   instance_type = "t2.micro"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.Subnet;
/// import com.pulumi.aws.ec2.SubnetArgs;
/// import com.pulumi.aws.ec2.NetworkInterface;
/// import com.pulumi.aws.ec2.NetworkInterfaceArgs;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
/// import com.pulumi.aws.ec2.inputs.InstancePrimaryNetworkInterfaceArgs;
/// import com.pulumi.aws.ec2.inputs.InstanceCreditSpecificationArgs;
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
///         var myVpc = new Vpc("myVpc", VpcArgs.builder()
///             .cidrBlock("172.16.0.0/16")
///             .tags(Map.of("Name", "tf-example"))
///             .build());
///
///         var mySubnet = new Subnet("mySubnet", SubnetArgs.builder()
///             .vpcId(myVpc.id())
///             .cidrBlock("172.16.10.0/24")
///             .availabilityZone("us-west-2a")
///             .tags(Map.of("Name", "tf-example"))
///             .build());
///
///         var example = new NetworkInterface("example", NetworkInterfaceArgs.builder()
///             .subnetId(mySubnet.id())
///             .privateIps("172.16.10.100")
///             .tags(Map.of("Name", "primary_network_interface"))
///             .build());
///
///         var exampleInstance = new Instance("exampleInstance", InstanceArgs.builder()
///             .primaryNetworkInterface(InstancePrimaryNetworkInterfaceArgs.builder()
///                 .networkInterfaceId(example.id())
///                 .build())
///             .creditSpecification(InstanceCreditSpecificationArgs.builder()
///                 .cpuCredits("unlimited")
///                 .build())
///             .ami("ami-005e54dee72cc1d00")
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.T2_Micro)
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   myVpc:
///     type: aws:ec2:Vpc
///     name: my_vpc
///     properties:
///       cidrBlock: 172.16.0.0/16
///       tags:
///         Name: tf-example
///   mySubnet:
///     type: aws:ec2:Subnet
///     name: my_subnet
///     properties:
///       vpcId: ${myVpc.id}
///       cidrBlock: 172.16.10.0/24
///       availabilityZone: us-west-2a
///       tags:
///         Name: tf-example
///   example:
///     type: aws:ec2:NetworkInterface
///     properties:
///       subnetId: ${mySubnet.id}
///       privateIps:
///         - 172.16.10.100
///       tags:
///         Name: primary_network_interface
///   exampleInstance:
///     type: aws:ec2:Instance
///     name: example
///     properties:
///       primaryNetworkInterface:
///         networkInterfaceId: ${example.id}
///       creditSpecification:
///         cpuCredits: unlimited
///       ami: ami-005e54dee72cc1d00
///       instanceType: t2.micro
/// ```
///
///
/// ### CPU options example
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.ec2.Vpc("example", {
///     cidrBlock: "172.16.0.0/16",
///     tags: {
///         Name: "tf-example",
///     },
/// });
/// const exampleSubnet = new aws.ec2.Subnet("example", {
///     vpcId: example.id,
///     cidrBlock: "172.16.10.0/24",
///     availabilityZone: "us-east-2a",
///     tags: {
///         Name: "tf-example",
///     },
/// });
/// const amzn_linux_2023_ami = aws.ec2.getAmi({
///     filters: [{
///         name: "name",
///         values: ["al2023-ami-2023.*-x86_64"],
///     }],
///     mostRecent: true,
///     owners: ["amazon"],
/// });
/// const exampleInstance = new aws.ec2.Instance("example", {
///     cpuOptions: {
///         coreCount: 2,
///         threadsPerCore: 2,
///     },
///     ami: amzn_linux_2023_ami.then(amzn_linux_2023_ami => amzn_linux_2023_ami.id),
///     instanceType: aws.ec2.InstanceType.C6a_2XLarge,
///     subnetId: exampleSubnet.id,
///     tags: {
///         Name: "tf-example",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.ec2.Vpc("example",
///     cidr_block="172.16.0.0/16",
///     tags={
///         "Name": "tf-example",
///     })
/// example_subnet = aws.ec2.Subnet("example",
///     vpc_id=example.id,
///     cidr_block="172.16.10.0/24",
///     availability_zone="us-east-2a",
///     tags={
///         "Name": "tf-example",
///     })
/// amzn_linux_2023_ami = aws.ec2.get_ami(filters=[{
///         "name": "name",
///         "values": ["al2023-ami-2023.*-x86_64"],
///     }],
///     most_recent=True,
///     owners=["amazon"])
/// example_instance = aws.ec2.Instance("example",
///     cpu_options={
///         "core_count": 2,
///         "threads_per_core": 2,
///     },
///     ami=amzn_linux_2023_ami.id,
///     instance_type=aws.ec2.InstanceType.C6A_2_X_LARGE,
///     subnet_id=example_subnet.id,
///     tags={
///         "Name": "tf-example",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Ec2.Vpc("example", new()
///     {
///         CidrBlock = "172.16.0.0/16",
///         Tags =
///         {
///             { "Name", "tf-example" },
///         },
///     });
///
///     var exampleSubnet = new Aws.Ec2.Subnet("example", new()
///     {
///         VpcId = example.Id,
///         CidrBlock = "172.16.10.0/24",
///         AvailabilityZone = "us-east-2a",
///         Tags =
///         {
///             { "Name", "tf-example" },
///         },
///     });
///
///     var amzn_linux_2023_ami = Aws.Ec2.GetAmi.Invoke(new()
///     {
///         Filters = new[]
///         {
///             new Aws.Ec2.Inputs.GetAmiFilterInputArgs
///             {
///                 Name = "name",
///                 Values = new[]
///                 {
///                     "al2023-ami-2023.*-x86_64",
///                 },
///             },
///         },
///         MostRecent = true,
///         Owners = new[]
///         {
///             "amazon",
///         },
///     });
///
///     var exampleInstance = new Aws.Ec2.Instance("example", new()
///     {
///         CpuOptions = new Aws.Ec2.Inputs.InstanceCpuOptionsArgs
///         {
///             CoreCount = 2,
///             ThreadsPerCore = 2,
///         },
///         Ami = amzn_linux_2023_ami.Apply(amzn_linux_2023_ami => amzn_linux_2023_ami.Apply(getAmiResult => getAmiResult.Id)),
///         InstanceType = Aws.Ec2.InstanceType.C6a_2XLarge,
///         SubnetId = exampleSubnet.Id,
///         Tags =
///         {
///             { "Name", "tf-example" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		example, err := ec2.NewVpc(ctx, "example", &ec2.VpcArgs{
/// 			CidrBlock: pulumi.String("172.16.0.0/16"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("tf-example"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		exampleSubnet, err := ec2.NewSubnet(ctx, "example", &ec2.SubnetArgs{
/// 			VpcId:            example.ID(),
/// 			CidrBlock:        pulumi.String("172.16.10.0/24"),
/// 			AvailabilityZone: pulumi.String("us-east-2a"),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("tf-example"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		amzn_linux_2023_ami, err := ec2.LookupAmi(ctx, &ec2.LookupAmiArgs{
/// 			Filters: []ec2.GetAmiFilter{
/// 				{
/// 					Name: "name",
/// 					Values: []string{
/// 						"al2023-ami-2023.*-x86_64",
/// 					},
/// 				},
/// 			},
/// 			MostRecent: pulumi.BoolRef(true),
/// 			Owners: []string{
/// 				"amazon",
/// 			},
/// 		}, nil)
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ec2.NewInstance(ctx, "example", &ec2.InstanceArgs{
/// 			CpuOptions: &ec2.InstanceCpuOptionsArgs{
/// 				CoreCount:      pulumi.Int(2),
/// 				ThreadsPerCore: pulumi.Int(2),
/// 			},
/// 			Ami:          pulumi.String(amzn_linux_2023_ami.Id),
/// 			InstanceType: pulumi.String(ec2.InstanceType_C6a_2XLarge),
/// 			SubnetId:     exampleSubnet.ID(),
/// 			Tags: pulumi.StringMap{
/// 				"Name": pulumi.String("tf-example"),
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
///   }
/// }
///
/// data "aws_ec2_ami" "amzn-linux-2023-ami" {
///   filters {
///     name   = "name"
///     values = ["al2023-ami-2023.*-x86_64"]
///   }
///   most_recent = true
///   owners      = ["amazon"]
/// }
///
/// resource "aws_ec2_vpc" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cidr_block = "172.16.0.0/16"
///   tags = {
///     "Name" = "tf-example"
///   }
/// }
/// resource "aws_ec2_subnet" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   vpc_id            = aws_ec2_vpc.example.id
///   cidr_block        = "172.16.10.0/24"
///   availability_zone = "us-east-2a"
///   tags = {
///     "Name" = "tf-example"
///   }
/// }
/// resource "aws_ec2_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   cpu_options = {
///     core_count       = 2
///     threads_per_core = 2
///   }
///   ami           = data.aws_ec2_ami.amzn-linux-2023-ami.id
///   instance_type = "c6a.2xlarge"
///   subnet_id     = aws_ec2_subnet.example.id
///   tags = {
///     "Name" = "tf-example"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Vpc;
/// import com.pulumi.aws.ec2.VpcArgs;
/// import com.pulumi.aws.ec2.Subnet;
/// import com.pulumi.aws.ec2.SubnetArgs;
/// import com.pulumi.aws.ec2.Ec2Functions;
/// import com.pulumi.aws.ec2.inputs.GetAmiArgs;
/// import com.pulumi.aws.ec2.inputs.GetAmiFilterArgs;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
/// import com.pulumi.aws.ec2.inputs.InstanceCpuOptionsArgs;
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
///         var example = new Vpc("example", VpcArgs.builder()
///             .cidrBlock("172.16.0.0/16")
///             .tags(Map.of("Name", "tf-example"))
///             .build());
///
///         var exampleSubnet = new Subnet("exampleSubnet", SubnetArgs.builder()
///             .vpcId(example.id())
///             .cidrBlock("172.16.10.0/24")
///             .availabilityZone("us-east-2a")
///             .tags(Map.of("Name", "tf-example"))
///             .build());
///
///         final var amzn-linux-2023-ami = Ec2Functions.getAmi(GetAmiArgs.builder()
///             .filters(GetAmiFilterArgs.builder()
///                 .name("name")
///                 .values("al2023-ami-2023.*-x86_64")
///                 .build())
///             .mostRecent(true)
///             .owners("amazon")
///             .build());
///
///         var exampleInstance = new Instance("exampleInstance", InstanceArgs.builder()
///             .cpuOptions(InstanceCpuOptionsArgs.builder()
///                 .coreCount(2)
///                 .threadsPerCore(2)
///                 .build())
///             .ami(amzn_linux_2023_ami.id())
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.C6a_2XLarge)
///             .subnetId(exampleSubnet.id())
///             .tags(Map.of("Name", "tf-example"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:ec2:Vpc
///     properties:
///       cidrBlock: 172.16.0.0/16
///       tags:
///         Name: tf-example
///   exampleSubnet:
///     type: aws:ec2:Subnet
///     name: example
///     properties:
///       vpcId: ${example.id}
///       cidrBlock: 172.16.10.0/24
///       availabilityZone: us-east-2a
///       tags:
///         Name: tf-example
///   exampleInstance:
///     type: aws:ec2:Instance
///     name: example
///     properties:
///       cpuOptions:
///         coreCount: 2
///         threadsPerCore: 2
///       ami: ${["amzn-linux-2023-ami"].id}
///       instanceType: c6a.2xlarge
///       subnetId: ${exampleSubnet.id}
///       tags:
///         Name: tf-example
/// variables:
///   amzn-linux-2023-ami:
///     fn::invoke:
///       function: aws:ec2:getAmi
///       arguments:
///         filters:
///           - name: name
///             values:
///               - al2023-ami-2023.*-x86_64
///         mostRecent: true
///         owners:
///           - amazon
/// ```
///
///
/// ### Host resource group or License Manager registered AMI example
///
/// A host resource group is a collection of Dedicated Hosts that you can manage as a single entity. As you launch instances, License Manager allocates the hosts and launches instances on them based on the settings that you configured. You can add existing Dedicated Hosts to a host resource group and take advantage of automated host management through License Manager.
///
/// &gt; **NOTE:** A dedicated host is automatically associated with a License Manager host resource group if **Allocate hosts automatically** is enabled. Otherwise, use the `hostResourceGroupArn` argument to explicitly associate the instance with the host resource group.
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const _this = new aws.ec2.Instance("this", {
///     ami: "ami-0dcc1e21636832c5d",
///     instanceType: aws.ec2.InstanceType.M5_Large,
///     hostResourceGroupArn: "arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost",
///     tenancy: "host",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// this = aws.ec2.Instance("this",
///     ami="ami-0dcc1e21636832c5d",
///     instance_type=aws.ec2.InstanceType.M5_LARGE,
///     host_resource_group_arn="arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost",
///     tenancy="host")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var @this = new Aws.Ec2.Instance("this", new()
///     {
///         Ami = "ami-0dcc1e21636832c5d",
///         InstanceType = Aws.Ec2.InstanceType.M5_Large,
///         HostResourceGroupArn = "arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost",
///         Tenancy = "host",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ec2"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ec2.NewInstance(ctx, "this", &ec2.InstanceArgs{
/// 			Ami:                  pulumi.String("ami-0dcc1e21636832c5d"),
/// 			InstanceType:         pulumi.String(ec2.InstanceType_M5_Large),
/// 			HostResourceGroupArn: pulumi.String("arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost"),
/// 			Tenancy:              pulumi.String("host"),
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
/// resource "aws_ec2_instance" "this" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   ami                     = "ami-0dcc1e21636832c5d"
///   instance_type           = "m5.large"
///   host_resource_group_arn = "arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost"
///   tenancy                 = "host"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ec2.Instance;
/// import com.pulumi.aws.ec2.InstanceArgs;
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
///         var this_ = new Instance("this", InstanceArgs.builder()
///             .ami("ami-0dcc1e21636832c5d")
///             .instanceType(com.pulumi.aws.ec2_InstanceType.enums.InstanceType.M5_Large)
///             .hostResourceGroupArn("arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost")
///             .tenancy("host")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   this:
///     type: aws:ec2:Instance
///     properties:
///       ami: ami-0dcc1e21636832c5d
///       instanceType: m5.large
///       hostResourceGroupArn: arn:aws:resource-groups:us-west-2:123456789012:group/win-testhost
///       tenancy: host
/// ```
///
///
/// &gt; **Note:** There are five types of tags relevant to an `aws.ec2.Instance`: (1) **instance tags** — applied to instances but not to `ebsBlockDevice` or `rootBlockDevice` volumes; (2) **default tags** — applied to the instance and to those volumes; (3) **volume tags** — applied during creation to `ebsBlockDevice` and `rootBlockDevice` volumes; (4) **root block device tags** — applied only to the `rootBlockDevice` volume (conflicts with `volumeTags`); (5) **EBS block device tags** — applied only to the specific `ebsBlockDevice` volume and cannot be updated (conflicts with `volumeTags`). Do not use `volumeTags` if you manage block device tags outside the `aws.ec2.Instance` configuration (e.g., using `tags` in an `aws.ebs.Volume` resource) as this causes resource cycling and inconsistent behavior.
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `id` - (String) ID of the instance.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import instances using the `id`. For example:
///
/// ```sh
/// $ pulumi import aws:ec2/instance:Instance web i-12345678
/// ```
class Instance extends pulumi.CustomResource {
  /// AMI to use for the instance. Required unless `launchTemplate` is specified and the Launch Template specifies an AMI. If an AMI is specified in the Launch Template, setting `ami` will override the AMI specified in the Launch Template.
  late final pulumi.Output<String> ami;
  /// ARN of the instance.
  late final pulumi.Output<String> arn;
  /// Whether to associate a public IP address with an instance in a VPC.
  late final pulumi.Output<bool> associatePublicIpAddress;
  /// AZ to start the instance in.
  late final pulumi.Output<String> availabilityZone;
  /// Describes an instance's Capacity Reservation targeting option. See Capacity Reservation Specification below for more details.
  late final pulumi.Output<InstanceCapacityReservationSpecification> capacityReservationSpecification;
  /// The CPU options for the instance. See CPU Options below for more details.
  late final pulumi.Output<InstanceCpuOptions> cpuOptions;
  /// Configuration block for customizing the credit specification of the instance. See Credit Specification below for more details. This provider will only perform drift detection of its value when present in a configuration. Removing this configuration on existing instances will only stop managing it. It will not change the configuration back to the default for the instance type.
  late final pulumi.Output<InstanceCreditSpecification?> creditSpecification;
  /// If true, enables [EC2 Instance Stop Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Stop_Start.html#Using_StopProtection).
  late final pulumi.Output<bool> disableApiStop;
  /// If true, enables [EC2 Instance Termination Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#Using_ChangingDisableAPITermination).
  late final pulumi.Output<bool> disableApiTermination;
  /// One or more configuration blocks with additional EBS block devices to attach to the instance. Block device configurations only apply on resource creation. See Block Devices below for details on attributes and drift detection. When accessing this as an attribute reference, it is a set of objects.
  late final pulumi.Output<List<InstanceEbsBlockDevice>> ebsBlockDevices;
  /// If true, the launched EC2 instance will be EBS-optimized. Note that if this is not set on an instance type that is optimized by default then this will show as disabled but if the instance type is optimized by default then there is no need to set this and there is no effect to disabling it. See the [EBS Optimized section](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSOptimized.html) of the AWS User Guide for more information.
  late final pulumi.Output<bool> ebsOptimized;
  /// Whether to assign a primary IPv6 Global Unicast Address (GUA) to the instance when launched in a dual-stack or IPv6-only subnet. A primary IPv6 address ensures a consistent IPv6 address for the instance and is automatically assigned by AWS to the ENI. Once enabled, the first IPv6 GUA becomes the primary IPv6 address and cannot be disabled. The primary IPv6 address remains until the instance is terminated or the ENI is detached. Disabling `enablePrimaryIpv6` after it has been enabled forces recreation of the instance.
  late final pulumi.Output<bool> enablePrimaryIpv6;
  /// Enable Nitro Enclaves on launched instances. See Enclave Options below for more details.
  late final pulumi.Output<InstanceEnclaveOptions> enclaveOptions;
  /// One or more configuration blocks to customize Ephemeral (also known as "Instance Store") volumes on the instance. See Block Devices below for details. When accessing this as an attribute reference, it is a set of objects.
  late final pulumi.Output<List<InstanceEphemeralBlockDevice>> ephemeralBlockDevices;
  /// Destroys instance even if `disableApiTermination` or `disableApiStop` is set to `true`. Defaults to `false`. Once this parameter is set to `true`, a successful `pulumi up` run before a destroy is required to update this value in the resource state. Without a successful `pulumi up` after this parameter is set, this flag will have no effect. If setting this field in the same operation that would require replacing the instance or destroying the instance, this flag will not work. Additionally when importing an instance, a successful `pulumi up` is required to set this value in state before it will take effect on a destroy operation.
  late final pulumi.Output<bool?> forceDestroy;
  /// If true, wait for password data to become available and retrieve it. Useful for getting the administrator password for instances running Microsoft Windows. The password data is exported to the `passwordData` attribute. See [GetPasswordData](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetPasswordData.html) for more information.
  late final pulumi.Output<bool?> getPasswordData;
  /// If true, the launched EC2 instance will support hibernation.
  late final pulumi.Output<bool?> hibernation;
  /// ID of a dedicated host that the instance will be assigned to. Use when an instance is to be launched on a specific dedicated host.
  late final pulumi.Output<String> hostId;
  /// ARN of the host resource group in which to launch the instances. If you specify an ARN, omit the `tenancy` parameter or set it to `host`.
  late final pulumi.Output<String> hostResourceGroupArn;
  /// IAM Instance Profile to launch the instance with. Specified as the name of the Instance Profile. Ensure your credentials have the correct permission to assign the instance profile according to the [EC2 documentation](http://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2.html#roles-usingrole-ec2instance-permissions), notably `iam:PassRole`.
  late final pulumi.Output<String> iamInstanceProfile;
  /// Shutdown behavior for the instance. Amazon defaults this to `stop` for EBS-backed instances and `terminate` for instance-store instances. Cannot be set on instance-store instances. See [Shutdown Behavior](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#Using_ChangingInstanceInitiatedShutdownBehavior) for more information.
  late final pulumi.Output<String> instanceInitiatedShutdownBehavior;
  /// Indicates whether this is a Spot Instance or a Scheduled Instance.
  late final pulumi.Output<String> instanceLifecycle;
  /// Describes the market (purchasing) option for the instances. See Market Options below for details on attributes.
  late final pulumi.Output<InstanceInstanceMarketOptions> instanceMarketOptions;
  /// State of the instance. One of: `pending`, `running`, `shutting-down`, `terminated`, `stopping`, `stopped`. See [Instance Lifecycle](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html) for more information.
  late final pulumi.Output<String> instanceState;
  /// Instance type to use for the instance. Required unless `launchTemplate` is specified and the Launch Template specifies an instance type. If an instance type is specified in the Launch Template, setting `instanceType` will override the instance type specified in the Launch Template. Updates to this field will trigger a stop/start of the EC2 instance.
  late final pulumi.Output<String> instanceType;
  /// Number of IPv6 addresses to associate with the primary network interface. Amazon EC2 chooses the IPv6 addresses from the range of your subnet.
  late final pulumi.Output<int> ipv6AddressCount;
  /// Specify one or more IPv6 addresses from the range of the subnet to associate with the primary network interface
  late final pulumi.Output<List<String>> ipv6Addresses;
  /// Key name of the Key Pair to use for the instance; which can be managed using the `aws.ec2.KeyPair` resource.
  late final pulumi.Output<String> keyName;
  /// Specifies a Launch Template to configure the instance. Parameters configured on this resource will override the corresponding parameters in the Launch Template. See Launch Template Specification below for more details.
  late final pulumi.Output<InstanceLaunchTemplate?> launchTemplate;
  /// Maintenance and recovery options for the instance. See Maintenance Options below for more details.
  late final pulumi.Output<InstanceMaintenanceOptions> maintenanceOptions;
  /// Customize the metadata options of the instance. See Metadata Options below for more details.
  late final pulumi.Output<InstanceMetadataOptions> metadataOptions;
  /// If true, the launched EC2 instance will have detailed monitoring enabled. (Available since v0.6.0)
  late final pulumi.Output<bool> monitoring;
  /// Customize network interfaces to be attached at instance boot time. See Network Interfaces below for more details.
  late final pulumi.Output<List<InstanceNetworkInterface>> networkInterfaces;
  /// ARN of the Outpost the instance is assigned to.
  late final pulumi.Output<String> outpostArn;
  /// Base-64 encoded encrypted password data for the instance. Useful for getting the administrator password for instances running Microsoft Windows. This attribute is only exported if `getPasswordData` is true. Note that this encrypted value will be stored in the state file, as with all exported attributes. See [GetPasswordData](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetPasswordData.html) for more information.
  late final pulumi.Output<String> passwordData;
  /// Placement Group to start the instance in. Conflicts with `placementGroupId`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  late final pulumi.Output<String> placementGroup;
  /// Placement Group ID to start the instance in. Conflicts with `placementGroup`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  late final pulumi.Output<String> placementGroupId;
  /// Number of the partition the instance is in. Valid only if the `aws.ec2.PlacementGroup` resource's `strategy` argument is set to `"partition"`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  late final pulumi.Output<int> placementPartitionNumber;
  /// The primary network interface. See Primary Network Interface below.
  late final pulumi.Output<InstancePrimaryNetworkInterface> primaryNetworkInterface;
  /// ID of the instance's primary network interface.
  late final pulumi.Output<String> primaryNetworkInterfaceId;
  /// Private DNS name assigned to the instance. Can only be used inside the Amazon EC2, and only available if you've enabled DNS hostnames for your VPC.
  late final pulumi.Output<String> privateDns;
  /// Options for the instance hostname. The default values are inherited from the subnet. See Private DNS Name Options below for more details.
  late final pulumi.Output<InstancePrivateDnsNameOptions> privateDnsNameOptions;
  /// Private IP address to associate with the instance in a VPC.
  late final pulumi.Output<String> privateIp;
  /// Public DNS name assigned to the instance. For EC2-VPC, this is only available if you've enabled DNS hostnames for your VPC.
  late final pulumi.Output<String> publicDns;
  /// Public IP address assigned to the instance, if applicable. **NOTE**: If you are using an `aws.ec2.Eip` with your instance, you should refer to the EIP's address directly and not use `publicIp` as this field will change after the EIP is attached.
  late final pulumi.Output<String> publicIp;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;
  /// Configuration block to customize details about the root block device of the instance. See Block Devices below for details. When accessing this as an attribute reference, it is a list containing one object.
  late final pulumi.Output<InstanceRootBlockDevice> rootBlockDevice;
  /// One or more secondary network interfaces to attach to the instance at launch time. See Secondary Network Interface below for more details.
  late final pulumi.Output<List<InstanceSecondaryNetworkInterface>> secondaryNetworkInterfaces;
  /// List of secondary private IPv4 addresses to assign to the instance's primary network interface (eth0) in a VPC. Can only be assigned to the primary network interface (eth0) attached at instance creation, not a pre-existing network interface i.e., referenced in a `networkInterface` block. Refer to the [Elastic network interfaces documentation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html#AvailableIpPerENI) to see the maximum number of private IP addresses allowed per instance type.
  late final pulumi.Output<List<String>> secondaryPrivateIps;
  /// List of security group names to associate with.
  ///
  /// &gt; **NOTE:** If you are creating Instances in a VPC, use `vpcSecurityGroupIds` instead.
  late final pulumi.Output<List<String>> securityGroups;
  /// Controls if traffic is routed to the instance when the destination address does not match the instance. Used for NAT or VPNs. Defaults true.
  late final pulumi.Output<bool?> sourceDestCheck;
  /// If the request is a Spot Instance request, the ID of the request.
  late final pulumi.Output<String> spotInstanceRequestId;
  /// VPC Subnet ID to launch in.
  late final pulumi.Output<String> subnetId;
  /// Map of tags to assign to the resource. Note that these tags apply to the instance and not block storage devices. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;
  /// Tenancy of the instance (if the instance is running in a VPC). An instance with a tenancy of `dedicated` runs on single-tenant hardware. The `host` tenancy is not supported for the import-instance command. Valid values are `default`, `dedicated`, and `host`.
  late final pulumi.Output<String> tenancy;
  /// User data to provide when launching the instance. Do not pass gzip-compressed data via this argument; see `userDataBase64` instead. Updates to this field will trigger a stop/start of the EC2 instance by default. If the `userDataReplaceOnChange` is set then updates to this field will trigger a destroy and recreate of the EC2 instance.
  late final pulumi.Output<String?> userData;
  /// Can be used instead of `userData` to pass base64-encoded binary data directly. Use this instead of `userData` whenever the value is not a valid UTF-8 string. For example, gzip-encoded user data must be base64-encoded and passed via this argument to avoid corruption. Updates to this field will trigger a stop/start of the EC2 instance by default. If the `userDataReplaceOnChange` is set then updates to this field will trigger a destroy and recreate of the EC2 instance.
  late final pulumi.Output<String> userDataBase64;
  /// When used in combination with `userData` or `userDataBase64` will trigger a destroy and recreate of the EC2 instance when set to `true`. Defaults to `false` if not set.
  late final pulumi.Output<bool?> userDataReplaceOnChange;
  /// Map of tags to assign, at instance-creation time, to root and EBS volumes.
  ///
  /// &gt; **NOTE:** Do not use `volumeTags` if you plan to manage block device tags outside the `aws.ec2.Instance` configuration, such as using `tags` in an `aws.ebs.Volume` resource attached via `aws.ec2.VolumeAttachment`. Doing so will result in resource cycling and inconsistent behavior.
  late final pulumi.Output<Map<String, String>?> volumeTags;
  /// List of security group IDs to associate with.
  late final pulumi.Output<List<String>> vpcSecurityGroupIds;

  /// Creates a new [Instance].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Instance]. {@macro pulumi_ec2_instance_instance_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Instance(
    String name, {
    InstanceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/instance:Instance',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.56.0').merge(options),
        ) {
    ami = registerOutput<String>('ami');
    arn = registerOutput<String>('arn');
    associatePublicIpAddress = registerOutput<bool>('associatePublicIpAddress');
    availabilityZone = registerOutput<String>('availabilityZone');
    capacityReservationSpecification = registerOutput<InstanceCapacityReservationSpecification>('capacityReservationSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCapacityReservationSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    cpuOptions = registerOutput<InstanceCpuOptions>('cpuOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCpuOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    creditSpecification = registerOutput<InstanceCreditSpecification?>('creditSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCreditSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    disableApiStop = registerOutput<bool>('disableApiStop');
    disableApiTermination = registerOutput<bool>('disableApiTermination');
    ebsBlockDevices = registerOutput<List<InstanceEbsBlockDevice>>('ebsBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEbsBlockDevice>(guardedValue, (value) => InstanceEbsBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    ebsOptimized = registerOutput<bool>('ebsOptimized');
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    enclaveOptions = registerOutput<InstanceEnclaveOptions>('enclaveOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceEnclaveOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    ephemeralBlockDevices = registerOutput<List<InstanceEphemeralBlockDevice>>('ephemeralBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEphemeralBlockDevice>(guardedValue, (value) => InstanceEphemeralBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    forceDestroy = registerOutput<bool?>('forceDestroy');
    getPasswordData = registerOutput<bool?>('getPasswordData');
    hibernation = registerOutput<bool?>('hibernation');
    hostId = registerOutput<String>('hostId');
    hostResourceGroupArn = registerOutput<String>('hostResourceGroupArn');
    iamInstanceProfile = registerOutput<String>('iamInstanceProfile');
    instanceInitiatedShutdownBehavior = registerOutput<String>('instanceInitiatedShutdownBehavior');
    instanceLifecycle = registerOutput<String>('instanceLifecycle');
    instanceMarketOptions = registerOutput<InstanceInstanceMarketOptions>('instanceMarketOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceInstanceMarketOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    instanceState = registerOutput<String>('instanceState');
    instanceType = registerOutput<String>('instanceType');
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6Addresses = registerOutput<List<String>>('ipv6Addresses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    keyName = registerOutput<String>('keyName');
    launchTemplate = registerOutput<InstanceLaunchTemplate?>('launchTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceLaunchTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maintenanceOptions = registerOutput<InstanceMaintenanceOptions>('maintenanceOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMaintenanceOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    metadataOptions = registerOutput<InstanceMetadataOptions>('metadataOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMetadataOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    monitoring = registerOutput<bool>('monitoring');
    networkInterfaces = registerOutput<List<InstanceNetworkInterface>>('networkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceNetworkInterface>(guardedValue, (value) => InstanceNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    outpostArn = registerOutput<String>('outpostArn');
    passwordData = registerOutput<String>('passwordData');
    placementGroup = registerOutput<String>('placementGroup');
    placementGroupId = registerOutput<String>('placementGroupId');
    placementPartitionNumber = registerOutput<int>('placementPartitionNumber');
    primaryNetworkInterface = registerOutput<InstancePrimaryNetworkInterface>('primaryNetworkInterface', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrimaryNetworkInterface.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    primaryNetworkInterfaceId = registerOutput<String>('primaryNetworkInterfaceId');
    privateDns = registerOutput<String>('privateDns');
    privateDnsNameOptions = registerOutput<InstancePrivateDnsNameOptions>('privateDnsNameOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrivateDnsNameOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    privateIp = registerOutput<String>('privateIp');
    publicDns = registerOutput<String>('publicDns');
    publicIp = registerOutput<String>('publicIp');
    region = registerOutput<String>('region');
    rootBlockDevice = registerOutput<InstanceRootBlockDevice>('rootBlockDevice', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceRootBlockDevice.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    secondaryNetworkInterfaces = registerOutput<List<InstanceSecondaryNetworkInterface>>('secondaryNetworkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceSecondaryNetworkInterface>(guardedValue, (value) => InstanceSecondaryNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    secondaryPrivateIps = registerOutput<List<String>>('secondaryPrivateIps', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    securityGroups = registerOutput<List<String>>('securityGroups', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    spotInstanceRequestId = registerOutput<String>('spotInstanceRequestId');
    subnetId = registerOutput<String>('subnetId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tenancy = registerOutput<String>('tenancy');
    userData = registerOutput<String?>('userData');
    userDataBase64 = registerOutput<String>('userDataBase64');
    userDataReplaceOnChange = registerOutput<bool?>('userDataReplaceOnChange');
    volumeTags = registerOutput<Map<String, String>?>('volumeTags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcSecurityGroupIds = registerOutput<List<String>>('vpcSecurityGroupIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
  }

  /// Gets an existing [Instance] resource's state with the given [name] and [id].
  static Instance get(
    String name,
    pulumi.Input<String> id, {
    InstanceState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Instance._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Instance._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:ec2/instance:Instance',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    ami = registerOutput<String>('ami');
    arn = registerOutput<String>('arn');
    associatePublicIpAddress = registerOutput<bool>('associatePublicIpAddress');
    availabilityZone = registerOutput<String>('availabilityZone');
    capacityReservationSpecification = registerOutput<InstanceCapacityReservationSpecification>('capacityReservationSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCapacityReservationSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    cpuOptions = registerOutput<InstanceCpuOptions>('cpuOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCpuOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    creditSpecification = registerOutput<InstanceCreditSpecification?>('creditSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCreditSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    disableApiStop = registerOutput<bool>('disableApiStop');
    disableApiTermination = registerOutput<bool>('disableApiTermination');
    ebsBlockDevices = registerOutput<List<InstanceEbsBlockDevice>>('ebsBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEbsBlockDevice>(guardedValue, (value) => InstanceEbsBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    ebsOptimized = registerOutput<bool>('ebsOptimized');
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    enclaveOptions = registerOutput<InstanceEnclaveOptions>('enclaveOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceEnclaveOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    ephemeralBlockDevices = registerOutput<List<InstanceEphemeralBlockDevice>>('ephemeralBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEphemeralBlockDevice>(guardedValue, (value) => InstanceEphemeralBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    forceDestroy = registerOutput<bool?>('forceDestroy');
    getPasswordData = registerOutput<bool?>('getPasswordData');
    hibernation = registerOutput<bool?>('hibernation');
    hostId = registerOutput<String>('hostId');
    hostResourceGroupArn = registerOutput<String>('hostResourceGroupArn');
    iamInstanceProfile = registerOutput<String>('iamInstanceProfile');
    instanceInitiatedShutdownBehavior = registerOutput<String>('instanceInitiatedShutdownBehavior');
    instanceLifecycle = registerOutput<String>('instanceLifecycle');
    instanceMarketOptions = registerOutput<InstanceInstanceMarketOptions>('instanceMarketOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceInstanceMarketOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    instanceState = registerOutput<String>('instanceState');
    instanceType = registerOutput<String>('instanceType');
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6Addresses = registerOutput<List<String>>('ipv6Addresses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    keyName = registerOutput<String>('keyName');
    launchTemplate = registerOutput<InstanceLaunchTemplate?>('launchTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceLaunchTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maintenanceOptions = registerOutput<InstanceMaintenanceOptions>('maintenanceOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMaintenanceOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    metadataOptions = registerOutput<InstanceMetadataOptions>('metadataOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMetadataOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    monitoring = registerOutput<bool>('monitoring');
    networkInterfaces = registerOutput<List<InstanceNetworkInterface>>('networkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceNetworkInterface>(guardedValue, (value) => InstanceNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    outpostArn = registerOutput<String>('outpostArn');
    passwordData = registerOutput<String>('passwordData');
    placementGroup = registerOutput<String>('placementGroup');
    placementGroupId = registerOutput<String>('placementGroupId');
    placementPartitionNumber = registerOutput<int>('placementPartitionNumber');
    primaryNetworkInterface = registerOutput<InstancePrimaryNetworkInterface>('primaryNetworkInterface', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrimaryNetworkInterface.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    primaryNetworkInterfaceId = registerOutput<String>('primaryNetworkInterfaceId');
    privateDns = registerOutput<String>('privateDns');
    privateDnsNameOptions = registerOutput<InstancePrivateDnsNameOptions>('privateDnsNameOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrivateDnsNameOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    privateIp = registerOutput<String>('privateIp');
    publicDns = registerOutput<String>('publicDns');
    publicIp = registerOutput<String>('publicIp');
    region = registerOutput<String>('region');
    rootBlockDevice = registerOutput<InstanceRootBlockDevice>('rootBlockDevice', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceRootBlockDevice.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    secondaryNetworkInterfaces = registerOutput<List<InstanceSecondaryNetworkInterface>>('secondaryNetworkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceSecondaryNetworkInterface>(guardedValue, (value) => InstanceSecondaryNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    secondaryPrivateIps = registerOutput<List<String>>('secondaryPrivateIps', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    securityGroups = registerOutput<List<String>>('securityGroups', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    spotInstanceRequestId = registerOutput<String>('spotInstanceRequestId');
    subnetId = registerOutput<String>('subnetId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tenancy = registerOutput<String>('tenancy');
    userData = registerOutput<String?>('userData');
    userDataBase64 = registerOutput<String>('userDataBase64');
    userDataReplaceOnChange = registerOutput<bool?>('userDataReplaceOnChange');
    volumeTags = registerOutput<Map<String, String>?>('volumeTags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcSecurityGroupIds = registerOutput<List<String>>('vpcSecurityGroupIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
  }

  /// Creates a typed reference to an existing [Instance] resource.
  Instance.reference(String urn)
    : super(
        'aws:ec2/instance:Instance',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    ami = registerOutput<String>('ami');
    arn = registerOutput<String>('arn');
    associatePublicIpAddress = registerOutput<bool>('associatePublicIpAddress');
    availabilityZone = registerOutput<String>('availabilityZone');
    capacityReservationSpecification = registerOutput<InstanceCapacityReservationSpecification>('capacityReservationSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCapacityReservationSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    cpuOptions = registerOutput<InstanceCpuOptions>('cpuOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCpuOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    creditSpecification = registerOutput<InstanceCreditSpecification?>('creditSpecification', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceCreditSpecification.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    disableApiStop = registerOutput<bool>('disableApiStop');
    disableApiTermination = registerOutput<bool>('disableApiTermination');
    ebsBlockDevices = registerOutput<List<InstanceEbsBlockDevice>>('ebsBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEbsBlockDevice>(guardedValue, (value) => InstanceEbsBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    ebsOptimized = registerOutput<bool>('ebsOptimized');
    enablePrimaryIpv6 = registerOutput<bool>('enablePrimaryIpv6');
    enclaveOptions = registerOutput<InstanceEnclaveOptions>('enclaveOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceEnclaveOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    ephemeralBlockDevices = registerOutput<List<InstanceEphemeralBlockDevice>>('ephemeralBlockDevices', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceEphemeralBlockDevice>(guardedValue, (value) => InstanceEphemeralBlockDevice.fromMap((value as Map).cast<String, dynamic>())); });
    forceDestroy = registerOutput<bool?>('forceDestroy');
    getPasswordData = registerOutput<bool?>('getPasswordData');
    hibernation = registerOutput<bool?>('hibernation');
    hostId = registerOutput<String>('hostId');
    hostResourceGroupArn = registerOutput<String>('hostResourceGroupArn');
    iamInstanceProfile = registerOutput<String>('iamInstanceProfile');
    instanceInitiatedShutdownBehavior = registerOutput<String>('instanceInitiatedShutdownBehavior');
    instanceLifecycle = registerOutput<String>('instanceLifecycle');
    instanceMarketOptions = registerOutput<InstanceInstanceMarketOptions>('instanceMarketOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceInstanceMarketOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    instanceState = registerOutput<String>('instanceState');
    instanceType = registerOutput<String>('instanceType');
    ipv6AddressCount = registerOutput<int>('ipv6AddressCount');
    ipv6Addresses = registerOutput<List<String>>('ipv6Addresses', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    keyName = registerOutput<String>('keyName');
    launchTemplate = registerOutput<InstanceLaunchTemplate?>('launchTemplate', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceLaunchTemplate.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    maintenanceOptions = registerOutput<InstanceMaintenanceOptions>('maintenanceOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMaintenanceOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    metadataOptions = registerOutput<InstanceMetadataOptions>('metadataOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceMetadataOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    monitoring = registerOutput<bool>('monitoring');
    networkInterfaces = registerOutput<List<InstanceNetworkInterface>>('networkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceNetworkInterface>(guardedValue, (value) => InstanceNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    outpostArn = registerOutput<String>('outpostArn');
    passwordData = registerOutput<String>('passwordData');
    placementGroup = registerOutput<String>('placementGroup');
    placementGroupId = registerOutput<String>('placementGroupId');
    placementPartitionNumber = registerOutput<int>('placementPartitionNumber');
    primaryNetworkInterface = registerOutput<InstancePrimaryNetworkInterface>('primaryNetworkInterface', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrimaryNetworkInterface.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    primaryNetworkInterfaceId = registerOutput<String>('primaryNetworkInterfaceId');
    privateDns = registerOutput<String>('privateDns');
    privateDnsNameOptions = registerOutput<InstancePrivateDnsNameOptions>('privateDnsNameOptions', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstancePrivateDnsNameOptions.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    privateIp = registerOutput<String>('privateIp');
    publicDns = registerOutput<String>('publicDns');
    publicIp = registerOutput<String>('publicIp');
    region = registerOutput<String>('region');
    rootBlockDevice = registerOutput<InstanceRootBlockDevice>('rootBlockDevice', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return InstanceRootBlockDevice.fromMap((guardedValue as Map).cast<String, dynamic>()); });
    secondaryNetworkInterfaces = registerOutput<List<InstanceSecondaryNetworkInterface>>('secondaryNetworkInterfaces', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<InstanceSecondaryNetworkInterface>(guardedValue, (value) => InstanceSecondaryNetworkInterface.fromMap((value as Map).cast<String, dynamic>())); });
    secondaryPrivateIps = registerOutput<List<String>>('secondaryPrivateIps', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    securityGroups = registerOutput<List<String>>('securityGroups', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
    sourceDestCheck = registerOutput<bool?>('sourceDestCheck');
    spotInstanceRequestId = registerOutput<String>('spotInstanceRequestId');
    subnetId = registerOutput<String>('subnetId');
    tags = registerOutput<Map<String, String>?>('tags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tagsAll = registerOutput<Map<String, String>>('tagsAll', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    tenancy = registerOutput<String>('tenancy');
    userData = registerOutput<String?>('userData');
    userDataBase64 = registerOutput<String>('userDataBase64');
    userDataReplaceOnChange = registerOutput<bool?>('userDataReplaceOnChange');
    volumeTags = registerOutput<Map<String, String>?>('volumeTags', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); });
    vpcSecurityGroupIds = registerOutput<List<String>>('vpcSecurityGroupIds', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); });
  }
}
