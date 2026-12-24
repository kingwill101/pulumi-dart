import 'package:pulumi/pulumi.dart' as pulumi;

import 'primary_contact_args.dart';
import 'primary_contact_state.dart';

/// Manages the specified primary contact information associated with an AWS Account.
///
/// ## Example Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const test = new aws.account.PrimaryContact("test", {
///     addressLine1: "123 Any Street",
///     city: "Seattle",
///     companyName: "Example Corp, Inc.",
///     countryCode: "US",
///     districtOrCounty: "King",
///     fullName: "My Name",
///     phoneNumber: "+64211111111",
///     postalCode: "98101",
///     stateOrRegion: "WA",
///     websiteUrl: "https://www.example.com",
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// test = aws.account.PrimaryContact("test",
///     address_line1="123 Any Street",
///     city="Seattle",
///     company_name="Example Corp, Inc.",
///     country_code="US",
///     district_or_county="King",
///     full_name="My Name",
///     phone_number="+64211111111",
///     postal_code="98101",
///     state_or_region="WA",
///     website_url="https://www.example.com")
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var test = new Aws.Account.PrimaryContact("test", new()
///     {
///         AddressLine1 = "123 Any Street",
///         City = "Seattle",
///         CompanyName = "Example Corp, Inc.",
///         CountryCode = "US",
///         DistrictOrCounty = "King",
///         FullName = "My Name",
///         PhoneNumber = "+64211111111",
///         PostalCode = "98101",
///         StateOrRegion = "WA",
///         WebsiteUrl = "https://www.example.com",
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/account"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := account.NewPrimaryContact(ctx, "test", &account.PrimaryContactArgs{
/// 			AddressLine1:     pulumi.String("123 Any Street"),
/// 			City:             pulumi.String("Seattle"),
/// 			CompanyName:      pulumi.String("Example Corp, Inc."),
/// 			CountryCode:      pulumi.String("US"),
/// 			DistrictOrCounty: pulumi.String("King"),
/// 			FullName:         pulumi.String("My Name"),
/// 			PhoneNumber:      pulumi.String("+64211111111"),
/// 			PostalCode:       pulumi.String("98101"),
/// 			StateOrRegion:    pulumi.String("WA"),
/// 			WebsiteUrl:       pulumi.String("https://www.example.com"),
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
/// resource "aws_account_primary_contact" "test" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   address_line_1     = "123 Any Street"
///   city               = "Seattle"
///   company_name       = "Example Corp, Inc."
///   country_code       = "US"
///   district_or_county = "King"
///   full_name          = "My Name"
///   phone_number       = "+64211111111"
///   postal_code        = "98101"
///   state_or_region    = "WA"
///   website_url        = "https://www.example.com"
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.account.PrimaryContact;
/// import com.pulumi.aws.account.PrimaryContactArgs;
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
///         var test = new PrimaryContact("test", PrimaryContactArgs.builder()
///             .addressLine1("123 Any Street")
///             .city("Seattle")
///             .companyName("Example Corp, Inc.")
///             .countryCode("US")
///             .districtOrCounty("King")
///             .fullName("My Name")
///             .phoneNumber("+64211111111")
///             .postalCode("98101")
///             .stateOrRegion("WA")
///             .websiteUrl("https://www.example.com")
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   test:
///     type: aws:account:PrimaryContact
///     properties:
///       addressLine1: 123 Any Street
///       city: Seattle
///       companyName: Example Corp, Inc.
///       countryCode: US
///       districtOrCounty: King
///       fullName: My Name
///       phoneNumber: '+64211111111'
///       postalCode: '98101'
///       stateOrRegion: WA
///       websiteUrl: https://www.example.com
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import the Primary Contact using the `accountId`. For example:
///
/// ```sh
/// $ pulumi import aws:account/primaryContact:PrimaryContact test 1234567890
/// ```
class PrimaryContact extends pulumi.CustomResource {
  /// The ID of the target account when managing member accounts. Will manage current user's account by default if omitted.
  late final pulumi.Output<String?> accountId;

  /// The first line of the primary contact address.
  late final pulumi.Output<String> addressLine1;

  /// The second line of the primary contact address, if any.
  late final pulumi.Output<String?> addressLine2;

  /// The third line of the primary contact address, if any.
  late final pulumi.Output<String?> addressLine3;

  /// The city of the primary contact address.
  late final pulumi.Output<String> city;

  /// The name of the company associated with the primary contact information, if any.
  late final pulumi.Output<String?> companyName;

  /// The ISO-3166 two-letter country code for the primary contact address.
  late final pulumi.Output<String> countryCode;

  /// The district or county of the primary contact address, if any.
  late final pulumi.Output<String?> districtOrCounty;

  /// The full name of the primary contact address.
  late final pulumi.Output<String> fullName;

  /// The phone number of the primary contact information. The number will be validated and, in some countries, checked for activation.
  late final pulumi.Output<String> phoneNumber;

  /// The postal code of the primary contact address.
  late final pulumi.Output<String> postalCode;

  /// The state or region of the primary contact address. This field is required in selected countries.
  late final pulumi.Output<String?> stateOrRegion;

  /// The URL of the website associated with the primary contact information, if any.
  late final pulumi.Output<String?> websiteUrl;

  /// Creates a new [PrimaryContact].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PrimaryContact]. {@macro pulumi_account_primary_contact_primary_contact_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PrimaryContact(
    String name, {
    PrimaryContactArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:account/primaryContact:PrimaryContact',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    accountId = registerOutput<String?>('accountId');
    addressLine1 = registerOutput<String>('addressLine1');
    addressLine2 = registerOutput<String?>('addressLine2');
    addressLine3 = registerOutput<String?>('addressLine3');
    city = registerOutput<String>('city');
    companyName = registerOutput<String?>('companyName');
    countryCode = registerOutput<String>('countryCode');
    districtOrCounty = registerOutput<String?>('districtOrCounty');
    fullName = registerOutput<String>('fullName');
    phoneNumber = registerOutput<String>('phoneNumber');
    postalCode = registerOutput<String>('postalCode');
    stateOrRegion = registerOutput<String?>('stateOrRegion');
    websiteUrl = registerOutput<String?>('websiteUrl');
  }

  /// Gets an existing [PrimaryContact] resource's state with the given [name] and [id].
  static PrimaryContact get(
    String name,
    pulumi.Input<String> id, {
    PrimaryContactState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PrimaryContact._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PrimaryContact._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:account/primaryContact:PrimaryContact',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accountId = registerOutput<String?>('accountId');
    addressLine1 = registerOutput<String>('addressLine1');
    addressLine2 = registerOutput<String?>('addressLine2');
    addressLine3 = registerOutput<String?>('addressLine3');
    city = registerOutput<String>('city');
    companyName = registerOutput<String?>('companyName');
    countryCode = registerOutput<String>('countryCode');
    districtOrCounty = registerOutput<String?>('districtOrCounty');
    fullName = registerOutput<String>('fullName');
    phoneNumber = registerOutput<String>('phoneNumber');
    postalCode = registerOutput<String>('postalCode');
    stateOrRegion = registerOutput<String?>('stateOrRegion');
    websiteUrl = registerOutput<String?>('websiteUrl');
  }

  /// Creates a typed reference to an existing [PrimaryContact] resource.
  PrimaryContact.reference(String urn)
    : super(
        'aws:account/primaryContact:PrimaryContact',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    accountId = registerOutput<String?>('accountId');
    addressLine1 = registerOutput<String>('addressLine1');
    addressLine2 = registerOutput<String?>('addressLine2');
    addressLine3 = registerOutput<String?>('addressLine3');
    city = registerOutput<String>('city');
    companyName = registerOutput<String?>('companyName');
    countryCode = registerOutput<String>('countryCode');
    districtOrCounty = registerOutput<String?>('districtOrCounty');
    fullName = registerOutput<String>('fullName');
    phoneNumber = registerOutput<String>('phoneNumber');
    postalCode = registerOutput<String>('postalCode');
    stateOrRegion = registerOutput<String?>('stateOrRegion');
    websiteUrl = registerOutput<String?>('websiteUrl');
  }
}
