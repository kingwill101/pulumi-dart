import 'package:pulumi/pulumi.dart' as pulumi;
import 'regex_match_set_args.dart';
import 'regex_match_set_regex_match_tuple.dart';
import 'regex_match_set_state.dart';

/// Provides a WAF Regional Regex Match Set Resource
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const exampleRegexPatternSet = new aws.wafregional.RegexPatternSet("example", {
///     name: "example",
///     regexPatternStrings: [
///         "one",
///         "two",
///     ],
/// });
/// const example = new aws.wafregional.RegexMatchSet("example", {
///     regexMatchTuples: [{
///         fieldToMatch: {
///             data: "User-Agent",
///             type: "HEADER",
///         },
///         regexPatternSetId: exampleRegexPatternSet.id,
///         textTransformation: "NONE",
///     }],
///     name: "example",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// example_regex_pattern_set = aws.wafregional.RegexPatternSet("example",
///     name="example",
///     regex_pattern_strings=[
///         "one",
///         "two",
///     ])
/// example = aws.wafregional.RegexMatchSet("example",
///     regex_match_tuples=[{
///         "field_to_match": {
///             "data": "User-Agent",
///             "type": "HEADER",
///         },
///         "regex_pattern_set_id": example_regex_pattern_set.id,
///         "text_transformation": "NONE",
///     }],
///     name="example")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleRegexPatternSet = new Aws.WafRegional.RegexPatternSet("example", new()
///     {
///         Name = "example",
///         RegexPatternStrings = new[]
///         {
///             "one",
///             "two",
///         },
///     });
///
///     var example = new Aws.WafRegional.RegexMatchSet("example", new()
///     {
///         RegexMatchTuples = new[]
///         {
///             new Aws.WafRegional.Inputs.RegexMatchSetRegexMatchTupleArgs
///             {
///                 FieldToMatch = new Aws.WafRegional.Inputs.RegexMatchSetRegexMatchTupleFieldToMatchArgs
///                 {
///                     Data = "User-Agent",
///                     Type = "HEADER",
///                 },
///                 RegexPatternSetId = exampleRegexPatternSet.Id,
///                 TextTransformation = "NONE",
///             },
///         },
///         Name = "example",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/wafregional"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		exampleRegexPatternSet, err := wafregional.NewRegexPatternSet(ctx, "example", &wafregional.RegexPatternSetArgs{
/// 			Name: pulumi.String("example"),
/// 			RegexPatternStrings: pulumi.StringArray{
/// 				pulumi.String("one"),
/// 				pulumi.String("two"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = wafregional.NewRegexMatchSet(ctx, "example", &wafregional.RegexMatchSetArgs{
/// 			RegexMatchTuples: wafregional.RegexMatchSetRegexMatchTupleArray{
/// 				&wafregional.RegexMatchSetRegexMatchTupleArgs{
/// 					FieldToMatch: &wafregional.RegexMatchSetRegexMatchTupleFieldToMatchArgs{
/// 						Data: pulumi.String("User-Agent"),
/// 						Type: pulumi.String("HEADER"),
/// 					},
/// 					RegexPatternSetId:  exampleRegexPatternSet.ID(),
/// 					TextTransformation: pulumi.String("NONE"),
/// 				},
/// 			},
/// 			Name: pulumi.String("example"),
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
/// resource "aws_wafregional_regex_match_set" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   regex_match_tuple {
///     field_to_match {
///       data = "User-Agent"
///       type = "HEADER"
///     }
///     regex_pattern_set_id = aws_wafregional_regex_pattern_set.example.id
///     text_transformation  = "NONE"
///   }
///   name = "example"
/// }
/// resource "aws_wafregional_regex_pattern_set" "example" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   name                  = "example"
///   regex_pattern_strings = ["one", "two"]
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.wafregional.RegexPatternSet;
/// import com.pulumi.aws.wafregional.RegexPatternSetArgs;
/// import com.pulumi.aws.wafregional.RegexMatchSet;
/// import com.pulumi.aws.wafregional.RegexMatchSetArgs;
/// import com.pulumi.aws.wafregional.inputs.RegexMatchSetRegexMatchTupleArgs;
/// import com.pulumi.aws.wafregional.inputs.RegexMatchSetRegexMatchTupleFieldToMatchArgs;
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
///         var exampleRegexPatternSet = new RegexPatternSet("exampleRegexPatternSet", RegexPatternSetArgs.builder()
///             .name("example")
///             .regexPatternStrings(
///                 "one",
///                 "two")
///             .build());
///
///         var example = new RegexMatchSet("example", RegexMatchSetArgs.builder()
///             .regexMatchTuples(RegexMatchSetRegexMatchTupleArgs.builder()
///                 .fieldToMatch(RegexMatchSetRegexMatchTupleFieldToMatchArgs.builder()
///                     .data("User-Agent")
///                     .type("HEADER")
///                     .build())
///                 .regexPatternSetId(exampleRegexPatternSet.id())
///                 .textTransformation("NONE")
///                 .build())
///             .name("example")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   example:
///     type: aws:wafregional:RegexMatchSet
///     properties:
///       regexMatchTuples:
///         - fieldToMatch:
///             data: User-Agent
///             type: HEADER
///           regexPatternSetId: ${exampleRegexPatternSet.id}
///           textTransformation: NONE
///       name: example
///   exampleRegexPatternSet:
///     type: aws:wafregional:RegexPatternSet
///     name: example
///     properties:
///       name: example
///       regexPatternStrings:
///         - one
///         - two
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import WAF Regional Regex Match Set using the ID. For example:
///
/// ```sh
/// $ pulumi import aws:wafregional/regexMatchSet:RegexMatchSet example a1b2c3d4-d5f6-7777-8888-9999aaaabbbbcccc
/// ```
class RegexMatchSet extends pulumi.CustomResource {
  /// Name or description of the Regex Match Set.
  late final pulumi.Output<String> name;
  /// Regular expression pattern that you want AWS WAF to search for in web requests, the location in requests that you want AWS WAF to search, and other settings. See `regexMatchTuple` Block below for details.
  late final pulumi.Output<List<RegexMatchSetRegexMatchTuple>?> regexMatchTuples;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Creates a new [RegexMatchSet].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [RegexMatchSet]. {@macro pulumi_wafregional_regex_match_set_regex_match_set_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  RegexMatchSet(
    String name, {
    RegexMatchSetArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:wafregional/regexMatchSet:RegexMatchSet',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
        ) {
    this.name = registerOutput<String>('name');
    regexMatchTuples = registerOutput<List<RegexMatchSetRegexMatchTuple>?>('regexMatchTuples', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RegexMatchSetRegexMatchTuple>(guardedValue, (value) => RegexMatchSetRegexMatchTuple.fromMap((value as Map).cast<String, dynamic>())); });
    region = registerOutput<String>('region');
  }

  /// Gets an existing [RegexMatchSet] resource's state with the given [name] and [id].
  static RegexMatchSet get(
    String name,
    pulumi.Input<String> id, {
    RegexMatchSetState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return RegexMatchSet._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  RegexMatchSet._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'aws:wafregional/regexMatchSet:RegexMatchSet',
          name,
          pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    this.name = registerOutput<String>('name');
    regexMatchTuples = registerOutput<List<RegexMatchSetRegexMatchTuple>?>('regexMatchTuples', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RegexMatchSetRegexMatchTuple>(guardedValue, (value) => RegexMatchSetRegexMatchTuple.fromMap((value as Map).cast<String, dynamic>())); });
    region = registerOutput<String>('region');
  }

  /// Creates a typed reference to an existing [RegexMatchSet] resource.
  RegexMatchSet.reference(String urn)
    : super(
        'aws:wafregional/regexMatchSet:RegexMatchSet',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    this.name = registerOutput<String>('name');
    regexMatchTuples = registerOutput<List<RegexMatchSetRegexMatchTuple>?>('regexMatchTuples', decoder: (raw) { final guardedValue = raw; if (guardedValue == null) return null; return pulumi.Input.decodeList<RegexMatchSetRegexMatchTuple>(guardedValue, (value) => RegexMatchSetRegexMatchTuple.fromMap((value as Map).cast<String, dynamic>())); });
    region = registerOutput<String>('region');
  }
}
