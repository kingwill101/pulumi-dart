import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_args.dart';
import 'parameter_state.dart';

/// Provides an SSM Parameter resource.
///
/// &gt; **Note:** The `overwrite` argument makes it possible to overwrite an existing SSM Parameter created outside of IAC.
///
///
/// ## Example Usage
///
/// ### Basic example
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const foo = new aws.ssm.Parameter("foo", {
///     name: "foo",
///     type: aws.ssm.ParameterType.String,
///     value: "bar",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// foo = aws.ssm.Parameter("foo",
///     name="foo",
///     type=aws.ssm.ParameterType.STRING,
///     value="bar")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var foo = new Aws.Ssm.Parameter("foo", new()
///     {
///         Name = "foo",
///         Type = Aws.Ssm.ParameterType.String,
///         Value = "bar",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ssm"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := ssm.NewParameter(ctx, "foo", &ssm.ParameterArgs{
/// 			Name:  pulumi.String("foo"),
/// 			Type:  pulumi.String(ssm.ParameterTypeString),
/// 			Value: pulumi.String("bar"),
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
/// resource "aws_ssm_parameter" "foo" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name  = "foo"
///   type  = "String"
///   value = "bar"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.ssm.Parameter;
/// import com.pulumi.aws.ssm.ParameterArgs;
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
///         var foo = new Parameter("foo", ParameterArgs.builder()
///             .name("foo")
///             .type(com.pulumi.aws.ssm.enums.ParameterType.String)
///             .value("bar")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   foo:
///     type: aws:ssm:Parameter
///     properties:
///       name: foo
///       type: String
///       value: bar
/// ```
///
///
/// ### Encrypted string using default SSM KMS key
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const _default = new aws.rds.Instance("default", {
///     allocatedStorage: 10,
///     storageType: aws.rds.StorageType.GP2,
///     engine: "mysql",
///     engineVersion: "5.7.16",
///     instanceClass: aws.rds.InstanceType.T4G_Micro,
///     dbName: "mydb",
///     username: "foo",
///     password: databaseMasterPassword,
///     dbSubnetGroupName: "my_database_subnet_group",
///     parameterGroupName: "default.mysql5.7",
/// });
/// const secret = new aws.ssm.Parameter("secret", {
///     name: "/production/database/password/master",
///     description: "The parameter description",
///     type: aws.ssm.ParameterType.SecureString,
///     value: databaseMasterPassword,
///     tags: {
///         environment: "production",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// default = aws.rds.Instance("default",
///     allocated_storage=10,
///     storage_type=aws.rds.StorageType.GP2,
///     engine="mysql",
///     engine_version="5.7.16",
///     instance_class=aws.rds.InstanceType.T4_G_MICRO,
///     db_name="mydb",
///     username="foo",
///     password=database_master_password,
///     db_subnet_group_name="my_database_subnet_group",
///     parameter_group_name="default.mysql5.7")
/// secret = aws.ssm.Parameter("secret",
///     name="/production/database/password/master",
///     description="The parameter description",
///     type=aws.ssm.ParameterType.SECURE_STRING,
///     value=database_master_password,
///     tags={
///         "environment": "production",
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
///     var @default = new Aws.Rds.Instance("default", new()
///     {
///         AllocatedStorage = 10,
///         StorageType = Aws.Rds.StorageType.GP2,
///         Engine = "mysql",
///         EngineVersion = "5.7.16",
///         InstanceClass = Aws.Rds.InstanceType.T4G_Micro,
///         DbName = "mydb",
///         Username = "foo",
///         Password = databaseMasterPassword,
///         DbSubnetGroupName = "my_database_subnet_group",
///         ParameterGroupName = "default.mysql5.7",
///     });
///
///     var secret = new Aws.Ssm.Parameter("secret", new()
///     {
///         Name = "/production/database/password/master",
///         Description = "The parameter description",
///         Type = Aws.Ssm.ParameterType.SecureString,
///         Value = databaseMasterPassword,
///         Tags =
///         {
///             { "environment", "production" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/rds"
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/ssm"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := rds.NewInstance(ctx, "default", &rds.InstanceArgs{
/// 			AllocatedStorage:   pulumi.Int(10),
/// 			StorageType:        pulumi.String(rds.StorageTypeGP2),
/// 			Engine:             pulumi.String("mysql"),
/// 			EngineVersion:      pulumi.String("5.7.16"),
/// 			InstanceClass:      pulumi.String(rds.InstanceType_T4G_Micro),
/// 			DbName:             pulumi.String("mydb"),
/// 			Username:           pulumi.String("foo"),
/// 			Password:           pulumi.Any(databaseMasterPassword),
/// 			DbSubnetGroupName:  pulumi.String("my_database_subnet_group"),
/// 			ParameterGroupName: pulumi.String("default.mysql5.7"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = ssm.NewParameter(ctx, "secret", &ssm.ParameterArgs{
/// 			Name:        pulumi.String("/production/database/password/master"),
/// 			Description: pulumi.String("The parameter description"),
/// 			Type:        pulumi.String(ssm.ParameterTypeSecureString),
/// 			Value:       pulumi.Any(databaseMasterPassword),
/// 			Tags: pulumi.StringMap{
/// 				"environment": pulumi.String("production"),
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
/// resource "aws_rds_instance" "default" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   allocated_storage    = 10
///   storage_type         = "gp2"
///   engine               = "mysql"
///   engine_version       = "5.7.16"
///   instance_class       = "db.t4g.micro"
///   db_name              = "mydb"
///   username             = "foo"
///   password             = databaseMasterPassword
///   db_subnet_group_name = "my_database_subnet_group"
///   parameter_group_name = "default.mysql5.7"
/// }
/// resource "aws_ssm_parameter" "secret" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name        = "/production/database/password/master"
///   description = "The parameter description"
///   type        = "SecureString"
///   value       = databaseMasterPassword
///   tags = {
///     "environment" = "production"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.rds.Instance;
/// import com.pulumi.aws.rds.InstanceArgs;
/// import com.pulumi.aws.ssm.Parameter;
/// import com.pulumi.aws.ssm.ParameterArgs;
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
///         var default_ = new Instance("default", InstanceArgs.builder()
///             .allocatedStorage(10)
///             .storageType(com.pulumi.aws.rds.enums.StorageType.GP2)
///             .engine("mysql")
///             .engineVersion("5.7.16")
///             .instanceClass(com.pulumi.aws.rds.enums.InstanceType.T4G_Micro)
///             .dbName("mydb")
///             .username("foo")
///             .password(databaseMasterPassword)
///             .dbSubnetGroupName("my_database_subnet_group")
///             .parameterGroupName("default.mysql5.7")
///             .build());
///
///         var secret = new Parameter("secret", ParameterArgs.builder()
///             .name("/production/database/password/master")
///             .description("The parameter description")
///             .type(com.pulumi.aws.ssm.enums.ParameterType.SecureString)
///             .value(databaseMasterPassword)
///             .tags(Map.of("environment", "production"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   default:
///     type: aws:rds:Instance
///     properties:
///       allocatedStorage: 10
///       storageType: gp2
///       engine: mysql
///       engineVersion: 5.7.16
///       instanceClass: db.t4g.micro
///       dbName: mydb
///       username: foo
///       password: ${databaseMasterPassword}
///       dbSubnetGroupName: my_database_subnet_group
///       parameterGroupName: default.mysql5.7
///   secret:
///     type: aws:ssm:Parameter
///     properties:
///       name: /production/database/password/master
///       description: The parameter description
///       type: SecureString
///       value: ${databaseMasterPassword}
///       tags:
///         environment: production
/// ```
///
///
/// ## Import
///
/// ### Identity Schema
///
/// #### Required
///
/// * `name` - (String) Name of the parameter.
///
/// #### Optional
///
/// * `accountId` (String) AWS Account where this resource is managed.
/// * `region` (String) Region where this resource is managed.
///
///
/// Using `pulumi import`, import SSM Parameters using the parameter store `name`. For example:
///
/// ```sh
/// $ pulumi import aws:ssm/parameter:Parameter example /my_path/my_paramname
/// ```
class Parameter extends pulumi.CustomResource {
  /// Regular expression used to validate the parameter value.
  late final pulumi.Output<String?> allowedPattern;

  /// ARN of the parameter.
  late final pulumi.Output<String> arn;

  /// Data type of the parameter. Valid values: `text`, `aws:ssm:integration` and `aws:ec2:image` for AMI format, see the [Native parameter support for AMI IDs](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-ec2-aliases.html).
  late final pulumi.Output<String> dataType;

  /// Description of the parameter.
  late final pulumi.Output<String?> description;

  /// Indicates whether the resource has a `valueWo` set.
  late final pulumi.Output<bool> hasValueWo;

  /// Value of the parameter. **Use caution:** This value is _never_ marked as sensitive in the pulumi preview output. This argument is not valid with a `type` of `SecureString`.
  late final pulumi.Output<String> insecureValue;

  /// KMS key ID or ARN for encrypting a SecureString.
  late final pulumi.Output<String> keyId;

  /// Name of the parameter. If the name contains a path (e.g., any forward slashes (`/`)), it must be fully qualified with a leading forward slash (`/`). For additional requirements and constraints, see the [AWS SSM User Guide](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-parameter-name-constraints.html).
  late final pulumi.Output<String> name;

  /// Overwrite an existing parameter. If not specified, defaults to `false` during create operations to avoid overwriting existing resources and then `true` for all subsequent operations once the resource is managed by IAC. Lifecycle rules should be used to manage non-standard update behavior.
  late final pulumi.Output<bool?> overwrite;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Parameter tier to assign to the parameter. If not specified, will use the default parameter tier for the region. Valid tiers are `Standard`, `Advanced`, and `Intelligent-Tiering`. Downgrading an `Advanced` tier parameter to `Standard` will recreate the resource. For more information on parameter tiers, see the [AWS SSM Parameter tier comparison and guide](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-advanced-parameters.html).
  late final pulumi.Output<String> tier;

  /// Type of the parameter. Valid types are `String`, `StringList` and `SecureString`.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<String> type;

  /// Value of the parameter. This value is always marked as sensitive in the pulumi preview output, regardless of `type
  late final pulumi.Output<String> value;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Value of the parameter. This value is always marked as sensitive in the pulumi preview output, regardless of `type`. Additionally, `write-only` values are never stored to state. If set, requires `valueWoVersion`.
  late final pulumi.Output<String?> valueWo;

  /// Required when `valueWo` is set. Changing this value triggers an update to `valueWo`.
  ///
  /// &gt; **NOTE:** `aws:ssm:integration` dataType parameters must be of the type `SecureString` and the name must start with the prefix `/d9d01087-4a3f-49e0-b0b4-d568d7826553/ssm/integrations/webhook/`. See [here](https://docs.aws.amazon.com/systems-manager/latest/userguide/creating-integrations.html) for information on the usage of `aws:ssm:integration` parameters.
  late final pulumi.Output<int?> valueWoVersion;

  /// Version of the parameter.
  late final pulumi.Output<int> version;

  /// Creates a new [Parameter].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Parameter]. {@macro pulumi_ssm_parameter_parameter_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Parameter(
    String name, {
    ParameterArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ssm/parameter:Parameter',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
         additionalSecretOutputs: const ['value', 'valueWo'],
       ) {
    allowedPattern = registerOutput<String?>('allowedPattern');
    arn = registerOutput<String>('arn');
    dataType = registerOutput<String>('dataType');
    description = registerOutput<String?>('description');
    hasValueWo = registerOutput<bool>('hasValueWo');
    insecureValue = registerOutput<String>('insecureValue');
    keyId = registerOutput<String>('keyId');
    this.name = registerOutput<String>('name');
    overwrite = registerOutput<bool?>('overwrite');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tier = registerOutput<String>('tier');
    type = registerOutput<String>('type');
    value = registerOutput<String>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
    version = registerOutput<int>('version');
  }

  /// Gets an existing [Parameter] resource's state with the given [name] and [id].
  static Parameter get(
    String name,
    pulumi.Input<String> id, {
    ParameterState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Parameter._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Parameter._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:ssm/parameter:Parameter',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    allowedPattern = registerOutput<String?>('allowedPattern');
    arn = registerOutput<String>('arn');
    dataType = registerOutput<String>('dataType');
    description = registerOutput<String?>('description');
    hasValueWo = registerOutput<bool>('hasValueWo');
    insecureValue = registerOutput<String>('insecureValue');
    keyId = registerOutput<String>('keyId');
    this.name = registerOutput<String>('name');
    overwrite = registerOutput<bool?>('overwrite');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tier = registerOutput<String>('tier');
    type = registerOutput<String>('type');
    value = registerOutput<String>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
    version = registerOutput<int>('version');
  }

  /// Creates a typed reference to an existing [Parameter] resource.
  Parameter.reference(String urn)
    : super(
        'aws:ssm/parameter:Parameter',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['value', 'valueWo'],
        isResourceReference: true,
      ) {
    allowedPattern = registerOutput<String?>('allowedPattern');
    arn = registerOutput<String>('arn');
    dataType = registerOutput<String>('dataType');
    description = registerOutput<String?>('description');
    hasValueWo = registerOutput<bool>('hasValueWo');
    insecureValue = registerOutput<String>('insecureValue');
    keyId = registerOutput<String>('keyId');
    name = registerOutput<String>('name');
    overwrite = registerOutput<bool?>('overwrite');
    region = registerOutput<String>('region');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tier = registerOutput<String>('tier');
    type = registerOutput<String>('type');
    value = registerOutput<String>('value', isSecret: true);
    valueWo = registerOutput<String?>('valueWo', isSecret: true);
    valueWoVersion = registerOutput<int?>('valueWoVersion');
    version = registerOutput<int>('version');
  }
}
