import 'package:pulumi/pulumi.dart' as pulumi;

import 'random_password_args.dart';
import 'random_password_state.dart';

/// &gt; If the managed resource supports a write-only attribute for the password (first introduced in Terraform 1.11), then the ephemeral variant of `random.RandomPassword` should be used, when possible, to avoid storing the password in the plan or state file.
///
/// Identical to `random.RandomString` with the exception that the result is treated as sensitive and, thus, _not_ displayed in console output. Read more about sensitive data handling in the Terraform documentation.
///
/// This resource *does* use a cryptographic random number generator.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
/// import * as random from "@pulumi/random";
///
/// const password = new random.RandomPassword("password", {
///     length: 16,
///     special: true,
///     overrideSpecial: "!#$%&*()-_=+[]{}<>:?",
/// });
/// const example = new aws.index.DbInstance("example", {
///     instanceClass: "db.t3.micro",
///     allocatedStorage: 64,
///     engine: "mysql",
///     username: "someone",
///     password: password.result,
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
/// import pulumi_random as random
///
/// password = random.RandomPassword("password",
///     length=16,
///     special=True,
///     override_special="!#$%&*()-_=+[]{}<>:?")
/// example = aws.DbInstance("example",
///     instance_class=db.t3.micro,
///     allocated_storage=64,
///     engine=mysql,
///     username=someone,
///     password=password.result)
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
/// using Random = Pulumi.Random;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var password = new Random.RandomPassword("password", new()
///     {
///         Length = 16,
///         Special = true,
///         OverrideSpecial = "!#$%&*()-_=+[]{}<>:?",
///     });
///
///     var example = new Aws.DbInstance("example", new()
///     {
///         InstanceClass = "db.t3.micro",
///         AllocatedStorage = 64,
///         Engine = "mysql",
///         Username = "someone",
///         Password = password.Result,
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws"
/// 	"github.com/pulumi/pulumi-random/sdk/v4/go/random"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		password, err := random.NewRandomPassword(ctx, "password", &random.RandomPasswordArgs{
/// 			Length:          pulumi.Int(16),
/// 			Special:         pulumi.Bool(true),
/// 			OverrideSpecial: pulumi.String("!#$%&*()-_=+[]{}<>:?"),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = aws.NewDbInstance(ctx, "example", &aws.DbInstanceArgs{
/// 			InstanceClass:    "db.t3.micro",
/// 			AllocatedStorage: 64,
/// 			Engine:           "mysql",
/// 			Username:         "someone",
/// 			Password:         password.Result,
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
///     random = {
///       source = "pulumi/random"
///     }
///   }
/// }
///
/// resource "random_random_password" "password" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   length           = 16
///   special          = true
///   override_special = "!#$%&*()-_=+[]{}<>:?"
/// }
/// resource "aws_db_instance" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   instance_class    = "db.t3.micro"
///   allocated_storage = 64
///   engine            = "mysql"
///   username          = "someone"
///   password          = random_random_password.password.result
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.random.RandomPassword;
/// import com.pulumi.random.RandomPasswordArgs;
/// import com.pulumi.aws.DbInstance;
/// import com.pulumi.aws.DbInstanceArgs;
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
///         var password = new RandomPassword("password", RandomPasswordArgs.builder()
///             .length(16)
///             .special(true)
///             .overrideSpecial("!#$%&*()-_=+[]{}<>:?")
///             .build());
///
///         var example = new DbInstance("example", DbInstanceArgs.builder()
///             .instanceClass("db.t3.micro")
///             .allocatedStorage(64)
///             .engine("mysql")
///             .username("someone")
///             .password(password.result())
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   password:
///     type: random:RandomPassword
///     properties:
///       length: 16
///       special: true
///       overrideSpecial: '!#$%&*()-_=+[]{}<>:?'
///   example:
///     type: aws:DbInstance
///     properties:
///       instanceClass: db.t3.micro
///       allocatedStorage: 64
///       engine: mysql
///       username: someone
///       password: ${password.result}
/// ```
///
///
/// ## Import
///
/// You can import external passwords into your Pulumi programs as follows:
///
/// ```sh<break>
/// $ import random:index/randomPassword:RandomPassword newPassword supersecret
/// <break>```
///
/// This command will encode the `supersecret` token in Pulumi state and generate a code suggestion to
/// include a new RandomPassword resource in your Pulumi program. Include the suggested code and do a
/// `pulumi up`. Your secret password is now securely stored in Pulumi, and you can reference it in your
/// Pulumi program as `newPassword.result`.
///
/// ```
class RandomPassword extends pulumi.CustomResource {
  /// A bcrypt hash of the generated random password. **NOTE**: If the generated random password is greater than 72 bytes in length, `bcryptHash` will contain a hash of the first 72 bytes.
  late final pulumi.Output<String> bcryptHash;

  /// Arbitrary map of values that, when changed, will trigger recreation of resource. See the main provider documentation for more information.
  late final pulumi.Output<Map<String, String>?> keepers;

  /// The length of the password desired. The minimum value for length is 1 and, length must also be &gt;= (`minUpper` + `minLower` + `minNumeric` + `minSpecial`).
  late final pulumi.Output<int> length;

  /// Include lowercase alphabet characters in the result. Default value is `true`.
  late final pulumi.Output<bool> lower;

  /// Minimum number of lowercase alphabet characters in the result. Default value is `0`.
  late final pulumi.Output<int> minLower;

  /// Minimum number of numeric characters in the result. Default value is `0`.
  late final pulumi.Output<int> minNumeric;

  /// Minimum number of special characters in the result. Default value is `0`.
  late final pulumi.Output<int> minSpecial;

  /// Minimum number of uppercase alphabet characters in the result. Default value is `0`.
  late final pulumi.Output<int> minUpper;

  /// Include numeric characters in the result. Default value is `true`. If `number`, `upper`, `lower`, and `special` are all configured, at least one of them must be set to `true`. **NOTE**: This is deprecated, use `numeric` instead.
  late final pulumi.Output<bool> number;

  /// Include numeric characters in the result. Default value is `true`. If `numeric`, `upper`, `lower`, and `special` are all configured, at least one of them must be set to `true`.
  late final pulumi.Output<bool> numeric;

  /// Supply your own list of special characters to use for password generation.  This overrides the default character list in the special argument.  The `special` argument must still be set to true for any overwritten characters to be used in generation.
  late final pulumi.Output<String?> overrideSpecial;

  /// The generated random password.
  late final pulumi.Output<String> result;

  /// Include special characters in the result. These are `!@#$%&*()-_=+[]{}&lt;&gt;:?`. Default value is `true`.
  late final pulumi.Output<bool> special;

  /// Include uppercase alphabet characters in the result. Default value is `true`.
  late final pulumi.Output<bool> upper;

  /// Creates a new [RandomPassword].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RandomPassword]. {@macro pulumi_index_random_password_random_password_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RandomPassword(
    String name, {
    RandomPasswordArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'random:index/randomPassword:RandomPassword',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '4.21.6').merge(options),
         additionalSecretOutputs: const ['bcryptHash', 'result'],
       ) {
    bcryptHash = registerOutput<String>('bcryptHash', isSecret: true);
    keepers = registerOutput<Map<String, String>?>(
      'keepers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    length = registerOutput<int>('length');
    lower = registerOutput<bool>('lower');
    minLower = registerOutput<int>('minLower');
    minNumeric = registerOutput<int>('minNumeric');
    minSpecial = registerOutput<int>('minSpecial');
    minUpper = registerOutput<int>('minUpper');
    number = registerOutput<bool>('number');
    numeric = registerOutput<bool>('numeric');
    overrideSpecial = registerOutput<String?>('overrideSpecial');
    result = registerOutput<String>('result', isSecret: true);
    special = registerOutput<bool>('special');
    upper = registerOutput<bool>('upper');
  }

  /// Gets an existing [RandomPassword] resource's state with the given [name] and [id].
  static RandomPassword get(
    String name,
    pulumi.Input<String> id, {
    RandomPasswordState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RandomPassword._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RandomPassword._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'random:index/randomPassword:RandomPassword',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    bcryptHash = registerOutput<String>('bcryptHash', isSecret: true);
    keepers = registerOutput<Map<String, String>?>(
      'keepers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    length = registerOutput<int>('length');
    lower = registerOutput<bool>('lower');
    minLower = registerOutput<int>('minLower');
    minNumeric = registerOutput<int>('minNumeric');
    minSpecial = registerOutput<int>('minSpecial');
    minUpper = registerOutput<int>('minUpper');
    number = registerOutput<bool>('number');
    numeric = registerOutput<bool>('numeric');
    overrideSpecial = registerOutput<String?>('overrideSpecial');
    result = registerOutput<String>('result', isSecret: true);
    special = registerOutput<bool>('special');
    upper = registerOutput<bool>('upper');
  }

  /// Creates a typed reference to an existing [RandomPassword] resource.
  RandomPassword.reference(String urn)
    : super(
        'random:index/randomPassword:RandomPassword',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['bcryptHash', 'result'],
        isResourceReference: true,
      ) {
    bcryptHash = registerOutput<String>('bcryptHash', isSecret: true);
    keepers = registerOutput<Map<String, String>?>(
      'keepers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    length = registerOutput<int>('length');
    lower = registerOutput<bool>('lower');
    minLower = registerOutput<int>('minLower');
    minNumeric = registerOutput<int>('minNumeric');
    minSpecial = registerOutput<int>('minSpecial');
    minUpper = registerOutput<int>('minUpper');
    number = registerOutput<bool>('number');
    numeric = registerOutput<bool>('numeric');
    overrideSpecial = registerOutput<String?>('overrideSpecial');
    result = registerOutput<String>('result', isSecret: true);
    special = registerOutput<bool>('special');
    upper = registerOutput<bool>('upper');
  }
}
