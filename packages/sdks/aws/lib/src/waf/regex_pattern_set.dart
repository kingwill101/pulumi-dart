import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_pattern_set_args.dart';
import 'regex_pattern_set_state.dart';

/// Provides a WAF Regex Pattern Set Resource
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const example = new aws.waf.RegexPatternSet("example", {
///     name: "my_waf_regex_pattern_set",
///     regexPatternStrings: [
///         "one",
///         "two",
///     ],
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example = aws.waf.RegexPatternSet("example",
///     name="my_waf_regex_pattern_set",
///     regex_pattern_strings=[
///         "one",
///         "two",
///     ])
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var example = new Aws.Waf.RegexPatternSet("example", new()
///     {
///         Name = "my_waf_regex_pattern_set",
///         RegexPatternStrings = new[]
///         {
///             "one",
///             "two",
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/waf"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := waf.NewRegexPatternSet(ctx, "example", &waf.RegexPatternSetArgs{
/// 			Name: pulumi.String("my_waf_regex_pattern_set"),
/// 			RegexPatternStrings: pulumi.StringArray{
/// 				pulumi.String("one"),
/// 				pulumi.String("two"),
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
/// resource "aws_waf_regex_pattern_set" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                  = "my_waf_regex_pattern_set"
///   regex_pattern_strings = ["one", "two"]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.waf.RegexPatternSet;
/// import com.pulumi.aws.waf.RegexPatternSetArgs;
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
///         var example = new RegexPatternSet("example", RegexPatternSetArgs.builder()
///             .name("my_waf_regex_pattern_set")
///             .regexPatternStrings(
///                 "one",
///                 "two")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:waf:RegexPatternSet
///     properties:
///       name: my_waf_regex_pattern_set
///       regexPatternStrings:
///         - one
///         - two
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import AWS WAF Regex Pattern Set using their ID. For example:
///
/// ```sh
/// $ pulumi import aws:waf/regexPatternSet:RegexPatternSet example a1b2c3d4-d5f6-7777-8888-9999aaaabbbbcccc
/// ```
class RegexPatternSet extends pulumi.CustomResource {
  /// ARN.
  late final pulumi.Output<String> arn;

  /// Name or description of the Regex Pattern Set.
  late final pulumi.Output<String> name;

  /// List of regular expression (regex) patterns for AWS WAF to search for, such as `B[a@]dB[o0]t`.
  late final pulumi.Output<List<String>?> regexPatternStrings;

  /// Creates a new [RegexPatternSet].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RegexPatternSet]. {@macro pulumi_waf_regex_pattern_set_regex_pattern_set_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RegexPatternSet(
    String name, {
    RegexPatternSetArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:waf/regexPatternSet:RegexPatternSet',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    regexPatternStrings = registerOutput<List<String>?>(
      'regexPatternStrings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Gets an existing [RegexPatternSet] resource's state with the given [name] and [id].
  static RegexPatternSet get(
    String name,
    pulumi.Input<String> id, {
    RegexPatternSetState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RegexPatternSet._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RegexPatternSet._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:waf/regexPatternSet:RegexPatternSet',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    this.name = registerOutput<String>('name');
    regexPatternStrings = registerOutput<List<String>?>(
      'regexPatternStrings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [RegexPatternSet] resource.
  RegexPatternSet.reference(String urn)
    : super(
        'aws:waf/regexPatternSet:RegexPatternSet',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    name = registerOutput<String>('name');
    regexPatternStrings = registerOutput<List<String>?>(
      'regexPatternStrings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
