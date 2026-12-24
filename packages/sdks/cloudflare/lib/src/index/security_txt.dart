import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_txt_args.dart';
import 'security_txt_state.dart';

/// Accepted Permissions
///
/// - `Zone Settings Read`
/// - `Zone Settings Write`
///
/// Security.txt configuration for a zone, including vulnerability reporting
/// contacts, disclosure policies, and other information published at
/// `/.well-known/security.txt` when enabled.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as cloudflare from "@pulumi/cloudflare";
///
/// const exampleSecurityTxt = new cloudflare.SecurityTxt("example_security_txt", {
///     zoneId: "023e105f4ecef8ad9ca31a8372d0c353",
///     contacts: [
///         "mailto:security@example.com",
///         "tel:+1-201-555-0123",
///         "https://example.com/security-contact.html",
///     ],
///     expires: "2027-12-31T23:59:59Z",
///     acknowledgments: ["https://example.com/hall-of-fame.html"],
///     canonicals: ["https://www.example.com/.well-known/security.txt"],
///     enabled: true,
///     encryptions: [
///         "https://example.com/pgp-key.txt",
///         "dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY",
///         "openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f",
///     ],
///     hirings: ["https://example.com/jobs.html"],
///     policies: ["https://example.com/disclosure-policy.html"],
///     preferredLanguages: "en, es, fr",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_cloudflare as cloudflare
///
/// example_security_txt = cloudflare.SecurityTxt("example_security_txt",
///     zone_id="023e105f4ecef8ad9ca31a8372d0c353",
///     contacts=[
///         "mailto:security@example.com",
///         "tel:+1-201-555-0123",
///         "https://example.com/security-contact.html",
///     ],
///     expires="2027-12-31T23:59:59Z",
///     acknowledgments=["https://example.com/hall-of-fame.html"],
///     canonicals=["https://www.example.com/.well-known/security.txt"],
///     enabled=True,
///     encryptions=[
///         "https://example.com/pgp-key.txt",
///         "dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY",
///         "openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f",
///     ],
///     hirings=["https://example.com/jobs.html"],
///     policies=["https://example.com/disclosure-policy.html"],
///     preferred_languages="en, es, fr")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Cloudflare = Pulumi.Cloudflare;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var exampleSecurityTxt = new Cloudflare.SecurityTxt("example_security_txt", new()
///     {
///         ZoneId = "023e105f4ecef8ad9ca31a8372d0c353",
///         Contacts = new[]
///         {
///             "mailto:security@example.com",
///             "tel:+1-201-555-0123",
///             "https://example.com/security-contact.html",
///         },
///         Expires = "2027-12-31T23:59:59Z",
///         Acknowledgments = new[]
///         {
///             "https://example.com/hall-of-fame.html",
///         },
///         Canonicals = new[]
///         {
///             "https://www.example.com/.well-known/security.txt",
///         },
///         Enabled = true,
///         Encryptions = new[]
///         {
///             "https://example.com/pgp-key.txt",
///             "dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY",
///             "openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f",
///         },
///         Hirings = new[]
///         {
///             "https://example.com/jobs.html",
///         },
///         Policies = new[]
///         {
///             "https://example.com/disclosure-policy.html",
///         },
///         PreferredLanguages = "en, es, fr",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-cloudflare/sdk/v6/go/cloudflare"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := cloudflare.NewSecurityTxt(ctx, "example_security_txt", &cloudflare.SecurityTxtArgs{
/// 			ZoneId: pulumi.String("023e105f4ecef8ad9ca31a8372d0c353"),
/// 			Contacts: pulumi.StringArray{
/// 				pulumi.String("mailto:security@example.com"),
/// 				pulumi.String("tel:+1-201-555-0123"),
/// 				pulumi.String("https://example.com/security-contact.html"),
/// 			},
/// 			Expires: pulumi.String("2027-12-31T23:59:59Z"),
/// 			Acknowledgments: pulumi.StringArray{
/// 				pulumi.String("https://example.com/hall-of-fame.html"),
/// 			},
/// 			Canonicals: pulumi.StringArray{
/// 				pulumi.String("https://www.example.com/.well-known/security.txt"),
/// 			},
/// 			Enabled: pulumi.Bool(true),
/// 			Encryptions: pulumi.StringArray{
/// 				pulumi.String("https://example.com/pgp-key.txt"),
/// 				pulumi.String("dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY"),
/// 				pulumi.String("openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f"),
/// 			},
/// 			Hirings: pulumi.StringArray{
/// 				pulumi.String("https://example.com/jobs.html"),
/// 			},
/// 			Policies: pulumi.StringArray{
/// 				pulumi.String("https://example.com/disclosure-policy.html"),
/// 			},
/// 			PreferredLanguages: pulumi.String("en, es, fr"),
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
///     cloudflare = {
///       source = "pulumi/cloudflare"
///     }
///   }
/// }
///
/// resource "cloudflare_security_txt" "example_security_txt" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   zone_id             = "023e105f4ecef8ad9ca31a8372d0c353"
///   contact             = ["mailto:security@example.com", "tel:+1-201-555-0123", "https://example.com/security-contact.html"]
///   expires             = "2027-12-31T23:59:59Z"
///   acknowledgments     = ["https://example.com/hall-of-fame.html"]
///   canonical           = ["https://www.example.com/.well-known/security.txt"]
///   enabled             = true
///   encryption          = ["https://example.com/pgp-key.txt", "dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY", "openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f"]
///   hiring              = ["https://example.com/jobs.html"]
///   policy              = ["https://example.com/disclosure-policy.html"]
///   preferred_languages = "en, es, fr"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.cloudflare.SecurityTxt;
/// import com.pulumi.cloudflare.SecurityTxtArgs;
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
///         var exampleSecurityTxt = new SecurityTxt("exampleSecurityTxt", SecurityTxtArgs.builder()
///             .zoneId("023e105f4ecef8ad9ca31a8372d0c353")
///             .contacts(
///                 "mailto:security@example.com",
///                 "tel:+1-201-555-0123",
///                 "https://example.com/security-contact.html")
///             .expires("2027-12-31T23:59:59Z")
///             .acknowledgments("https://example.com/hall-of-fame.html")
///             .canonicals("https://www.example.com/.well-known/security.txt")
///             .enabled(true)
///             .encryptions(
///                 "https://example.com/pgp-key.txt",
///                 "dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY",
///                 "openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f")
///             .hirings("https://example.com/jobs.html")
///             .policies("https://example.com/disclosure-policy.html")
///             .preferredLanguages("en, es, fr")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   exampleSecurityTxt:
///     type: cloudflare:SecurityTxt
///     name: example_security_txt
///     properties:
///       zoneId: 023e105f4ecef8ad9ca31a8372d0c353
///       contacts:
///         - mailto:security@example.com
///         - tel:+1-201-555-0123
///         - https://example.com/security-contact.html
///       expires: 2027-12-31T23:59:59Z
///       acknowledgments:
///         - https://example.com/hall-of-fame.html
///       canonicals:
///         - https://www.example.com/.well-known/security.txt
///       enabled: true
///       encryptions:
///         - https://example.com/pgp-key.txt
///         - dns:5d2d37ab76d47d36._openpgpkey.example.com?type=OPENPGPKEY
///         - openpgp4fpr:5f2de5521c63a801ab59ccb603d49de44b29100f
///       hirings:
///         - https://example.com/jobs.html
///       policies:
///         - https://example.com/disclosure-policy.html
///       preferredLanguages: en, es, fr
/// ```
///
///
/// ## Import
///
/// ```sh
/// $ pulumi import cloudflare:index/securityTxt:SecurityTxt example '<zone_id>'
/// ```
class SecurityTxt extends pulumi.CustomResource {
  /// Link(s) to a page where security researchers are recognised for their reports.
  late final pulumi.Output<List<String>?> acknowledgments;

  /// Canonical URI where the security.txt file is located.
  late final pulumi.Output<List<String>?> canonicals;

  /// Methods that researchers should use for reporting vulnerabilities. Can be a URI for an email address, phone number, or URL.
  late final pulumi.Output<List<String>> contacts;

  /// Whether or not to serve the security.txt file in this zone. If false, security.txt requests will pass through to the origin server.
  late final pulumi.Output<bool> enabled;

  /// URI(s) pointing to a location where an encryption key that researchers should use for encrypted communications can be retrieved. The key itself must not appear in this field.
  late final pulumi.Output<List<String>?> encryptions;

  /// RFC3339-formatted date and time string indicating the time that, after which, the contents of the security.txt file should be considered stale. It is recommended that this value is less than a year into the future.
  late final pulumi.Output<String> expires;

  /// Link(s) to any security-related job positions.
  late final pulumi.Output<List<String>?> hirings;

  /// Link(s) to where a vulnerability disclosure policy is located.
  late final pulumi.Output<List<String>?> policies;

  /// Comma-separated list of natural languages that are preferred when submitting security reports. Language codes should be as defined in RFC5646.
  late final pulumi.Output<String> preferredLanguages;

  /// Identifier.
  late final pulumi.Output<String> zoneId;

  /// Creates a new [SecurityTxt].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SecurityTxt]. {@macro pulumi_index_security_txt_security_txt_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SecurityTxt(
    String name, {
    SecurityTxtArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/securityTxt:SecurityTxt',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '6.25.0').merge(options),
       ) {
    acknowledgments = registerOutput<List<String>?>(
      'acknowledgments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    canonicals = registerOutput<List<String>?>(
      'canonicals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    enabled = registerOutput<bool>('enabled');
    encryptions = registerOutput<List<String>?>(
      'encryptions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    expires = registerOutput<String>('expires');
    hirings = registerOutput<List<String>?>(
      'hirings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    policies = registerOutput<List<String>?>(
      'policies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    preferredLanguages = registerOutput<String>('preferredLanguages');
    zoneId = registerOutput<String>('zoneId');
  }

  /// Gets an existing [SecurityTxt] resource's state with the given [name] and [id].
  static SecurityTxt get(
    String name,
    pulumi.Input<String> id, {
    SecurityTxtState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return SecurityTxt._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  SecurityTxt._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'cloudflare:index/securityTxt:SecurityTxt',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    acknowledgments = registerOutput<List<String>?>(
      'acknowledgments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    canonicals = registerOutput<List<String>?>(
      'canonicals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    enabled = registerOutput<bool>('enabled');
    encryptions = registerOutput<List<String>?>(
      'encryptions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    expires = registerOutput<String>('expires');
    hirings = registerOutput<List<String>?>(
      'hirings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    policies = registerOutput<List<String>?>(
      'policies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    preferredLanguages = registerOutput<String>('preferredLanguages');
    zoneId = registerOutput<String>('zoneId');
  }

  /// Creates a typed reference to an existing [SecurityTxt] resource.
  SecurityTxt.reference(String urn)
    : super(
        'cloudflare:index/securityTxt:SecurityTxt',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    acknowledgments = registerOutput<List<String>?>(
      'acknowledgments',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    canonicals = registerOutput<List<String>?>(
      'canonicals',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    enabled = registerOutput<bool>('enabled');
    encryptions = registerOutput<List<String>?>(
      'encryptions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    expires = registerOutput<String>('expires');
    hirings = registerOutput<List<String>?>(
      'hirings',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    policies = registerOutput<List<String>?>(
      'policies',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    preferredLanguages = registerOutput<String>('preferredLanguages');
    zoneId = registerOutput<String>('zoneId');
  }
}
