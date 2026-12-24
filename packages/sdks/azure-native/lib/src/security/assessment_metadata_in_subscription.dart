import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_metadata_in_subscription_args.dart';
import 'security_assessment_metadata_partner_data_response.dart';
import 'security_assessment_metadata_properties_response_response_publish_dates.dart';

/// Security assessment metadata response
///
/// Uses Azure REST API version 2021-06-01. In version 2.x of the Azure Native provider, it used API version 2021-06-01.
///
/// Other available API versions: 2020-01-01, 2025-05-04. These can be accessed by generating a local SDK package using the CLI command `pulumi package add azure-native security [ApiVersion]`. See the [version guide](../../../version-guide/#accessing-any-api-version-via-local-packages) for details.
///
/// {{% examples %}}
/// ## Example Usage
/// {{% example %}}
/// ### Create security assessment metadata for subscription
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using AzureNative = Pulumi.AzureNative;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var assessmentMetadataInSubscription = new AzureNative.Security.AssessmentMetadataInSubscription("assessmentMetadataInSubscription", new()
///     {
///         AssessmentMetadataName = "ca039e75-a276-4175-aebc-bcd41e4b14b7",
///         AssessmentType = AzureNative.Security.AssessmentType.CustomerManaged,
///         Categories =
///         {
///             AzureNative.Security.Categories.Compute,
///         },
///         Description = "Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities.",
///         DisplayName = "Install endpoint protection solution on virtual machine scale sets",
///         ImplementationEffort = AzureNative.Security.ImplementationEffort.Low,
///         RemediationDescription = "To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>",
///         Severity = AzureNative.Security.Severity.Medium,
///         Threats =
///         {
///             AzureNative.Security.Threats.DataExfiltration,
///             AzureNative.Security.Threats.DataSpillage,
///             AzureNative.Security.Threats.MaliciousInsider,
///         },
///         UserImpact = AzureNative.Security.UserImpact.Low,
///     });
///
/// });
///
///
/// ```
///
/// ```go
/// package main
///
/// import (
/// 	security "github.com/pulumi/pulumi-azure-native-sdk/security/v3"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := security.NewAssessmentMetadataInSubscription(ctx, "assessmentMetadataInSubscription", &security.AssessmentMetadataInSubscriptionArgs{
/// 			AssessmentMetadataName: pulumi.String("ca039e75-a276-4175-aebc-bcd41e4b14b7"),
/// 			AssessmentType:         pulumi.String(security.AssessmentTypeCustomerManaged),
/// 			Categories: pulumi.StringArray{
/// 				pulumi.String(security.CategoriesCompute),
/// 			},
/// 			Description:            pulumi.String("Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities."),
/// 			DisplayName:            pulumi.String("Install endpoint protection solution on virtual machine scale sets"),
/// 			ImplementationEffort:   pulumi.String(security.ImplementationEffortLow),
/// 			RemediationDescription: pulumi.String("To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>"),
/// 			Severity:               pulumi.String(security.SeverityMedium),
/// 			Threats: pulumi.StringArray{
/// 				pulumi.String(security.ThreatsDataExfiltration),
/// 				pulumi.String(security.ThreatsDataSpillage),
/// 				pulumi.String(security.ThreatsMaliciousInsider),
/// 			},
/// 			UserImpact: pulumi.String(security.UserImpactLow),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
///
/// ```
///
/// ```hcl
/// terraform {
///   required_providers {
///     azure-native = {
///       source = "pulumi/azure-native"
///     }
///   }
/// }
///
/// resource "azure-native_security_assessment_metadata_in_subscription" "assessmentMetadataInSubscription" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   assessment_metadata_name = "ca039e75-a276-4175-aebc-bcd41e4b14b7"
///   assessment_type          = "CustomerManaged"
///   categories               = ["Compute"]
///   description              = "Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities."
///   display_name             = "Install endpoint protection solution on virtual machine scale sets"
///   implementation_effort    = "Low"
///   remediation_description  = "To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>"
///   severity                 = "Medium"
///   threats                  = ["dataExfiltration", "dataSpillage", "maliciousInsider"]
///   user_impact              = "Low"
/// }
///
/// ```
///
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.azurenative.security.AssessmentMetadataInSubscription;
/// import com.pulumi.azurenative.security.AssessmentMetadataInSubscriptionArgs;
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
///         var assessmentMetadataInSubscription = new AssessmentMetadataInSubscription("assessmentMetadataInSubscription", AssessmentMetadataInSubscriptionArgs.builder()
///             .assessmentMetadataName("ca039e75-a276-4175-aebc-bcd41e4b14b7")
///             .assessmentType("CustomerManaged")
///             .categories("Compute")
///             .description("Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities.")
///             .displayName("Install endpoint protection solution on virtual machine scale sets")
///             .implementationEffort("Low")
///             .remediationDescription("To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>")
///             .severity("Medium")
///             .threats(
///                 "dataExfiltration",
///                 "dataSpillage",
///                 "maliciousInsider")
///             .userImpact("Low")
///             .build());
///
///     }
/// }
///
/// ```
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as azure_native from "@pulumi/azure-native";
///
/// const assessmentMetadataInSubscription = new azure_native.security.AssessmentMetadataInSubscription("assessmentMetadataInSubscription", {
///     assessmentMetadataName: "ca039e75-a276-4175-aebc-bcd41e4b14b7",
///     assessmentType: azure_native.security.AssessmentType.CustomerManaged,
///     categories: [azure_native.security.Categories.Compute],
///     description: "Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities.",
///     displayName: "Install endpoint protection solution on virtual machine scale sets",
///     implementationEffort: azure_native.security.ImplementationEffort.Low,
///     remediationDescription: "To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>",
///     severity: azure_native.security.Severity.Medium,
///     threats: [
///         azure_native.security.Threats.DataExfiltration,
///         azure_native.security.Threats.DataSpillage,
///         azure_native.security.Threats.MaliciousInsider,
///     ],
///     userImpact: azure_native.security.UserImpact.Low,
/// });
///
/// ```
///
/// ```python
/// import pulumi
/// import pulumi_azure_native as azure_native
///
/// assessment_metadata_in_subscription = azure_native.security.AssessmentMetadataInSubscription("assessmentMetadataInSubscription",
///     assessment_metadata_name="ca039e75-a276-4175-aebc-bcd41e4b14b7",
///     assessment_type=azure_native.security.AssessmentType.CUSTOMER_MANAGED,
///     categories=[azure_native.security.Categories.COMPUTE],
///     description="Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities.",
///     display_name="Install endpoint protection solution on virtual machine scale sets",
///     implementation_effort=azure_native.security.ImplementationEffort.LOW,
///     remediation_description="To install an endpoint protection solution: 1.  <a href=\"https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set\">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>",
///     severity=azure_native.security.Severity.MEDIUM,
///     threats=[
///         azure_native.security.Threats.DATA_EXFILTRATION,
///         azure_native.security.Threats.DATA_SPILLAGE,
///         azure_native.security.Threats.MALICIOUS_INSIDER,
///     ],
///     user_impact=azure_native.security.UserImpact.LOW)
///
/// ```
///
/// ```yaml
/// resources:
///   assessmentMetadataInSubscription:
///     type: azure-native:security:AssessmentMetadataInSubscription
///     properties:
///       assessmentMetadataName: ca039e75-a276-4175-aebc-bcd41e4b14b7
///       assessmentType: CustomerManaged
///       categories:
///         - Compute
///       description: Install an endpoint protection solution on your virtual machines scale sets, to protect them from threats and vulnerabilities.
///       displayName: Install endpoint protection solution on virtual machine scale sets
///       implementationEffort: Low
///       remediationDescription: 'To install an endpoint protection solution: 1.  <a href="https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-faq#how-do-i-turn-on-antimalware-in-my-virtual-machine-scale-set">Follow the instructions in How do I turn on antimalware in my virtual machine scale set</a>'
///       severity: Medium
///       threats:
///         - dataExfiltration
///         - dataSpillage
///         - maliciousInsider
///       userImpact: Low
///
/// ```
///
/// {{% /example %}}
/// {{% /examples %}}
///
/// ## Import
///
/// An existing resource can be imported using its type token, name, and identifier, e.g.
///
/// ```sh
/// $ pulumi import azure-native:security:AssessmentMetadataInSubscription ca039e75-a276-4175-aebc-bcd41e4b14b7 /subscriptions/{subscriptionId}/providers/Microsoft.Security/assessmentMetadata/{assessmentMetadataName}
/// ```
class AssessmentMetadataInSubscription extends pulumi.CustomResource {
  /// BuiltIn if the assessment based on built-in Azure Policy definition, Custom if the assessment based on custom Azure Policy definition
  late final pulumi.Output<String> assessmentType;

  /// The Azure API version of the resource.
  late final pulumi.Output<String> azureApiVersion;
  late final pulumi.Output<List<String>?> categories;

  /// Human readable description of the assessment
  late final pulumi.Output<String?> description;

  /// User friendly display name of the assessment
  late final pulumi.Output<String> displayName;

  /// The implementation effort required to remediate this assessment
  late final pulumi.Output<String?> implementationEffort;

  /// Resource name
  late final pulumi.Output<String> name;

  /// Describes the partner that created the assessment
  late final pulumi.Output<SecurityAssessmentMetadataPartnerDataResponse?>
  partnerData;
  late final pulumi.Output<String?> plannedDeprecationDate;

  /// Azure resource ID of the policy definition that turns this assessment calculation on
  late final pulumi.Output<String> policyDefinitionId;

  /// True if this assessment is in preview release status
  late final pulumi.Output<bool?> preview;
  late final pulumi.Output<
    SecurityAssessmentMetadataPropertiesResponseResponsePublishDates?
  >
  publishDates;

  /// Human readable description of what you should do to mitigate this security issue
  late final pulumi.Output<String?> remediationDescription;

  /// The severity level of the assessment
  late final pulumi.Output<String> severity;
  late final pulumi.Output<List<String>?> tactics;
  late final pulumi.Output<List<String>?> techniques;
  late final pulumi.Output<List<String>?> threats;

  /// Resource type
  late final pulumi.Output<String> type;

  /// The user impact of the assessment
  late final pulumi.Output<String?> userImpact;

  /// Creates a new [AssessmentMetadataInSubscription].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AssessmentMetadataInSubscription]. {@macro pulumi_security_assessment_metadata_in_subscription_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AssessmentMetadataInSubscription(
    String name, {
    AssessmentMetadataInSubscriptionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'azure-native:security:AssessmentMetadataInSubscription',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    assessmentType = registerOutput<String>('assessmentType');
    azureApiVersion = registerOutput<String>('azureApiVersion');
    categories = registerOutput<List<String>?>(
      'categories',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    description = registerOutput<String?>('description');
    displayName = registerOutput<String>('displayName');
    implementationEffort = registerOutput<String?>('implementationEffort');
    this.name = registerOutput<String>('name');
    partnerData =
        registerOutput<SecurityAssessmentMetadataPartnerDataResponse?>(
          'partnerData',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            SecurityAssessmentMetadataPartnerDataResponse.fromMap,
          ),
        );
    plannedDeprecationDate = registerOutput<String?>('plannedDeprecationDate');
    policyDefinitionId = registerOutput<String>('policyDefinitionId');
    preview = registerOutput<bool?>('preview');
    publishDates =
        registerOutput<
          SecurityAssessmentMetadataPropertiesResponseResponsePublishDates?
        >(
          'publishDates',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            SecurityAssessmentMetadataPropertiesResponseResponsePublishDates
                .fromMap,
          ),
        );
    remediationDescription = registerOutput<String?>('remediationDescription');
    severity = registerOutput<String>('severity');
    tactics = registerOutput<List<String>?>(
      'tactics',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    techniques = registerOutput<List<String>?>(
      'techniques',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    threats = registerOutput<List<String>?>(
      'threats',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    userImpact = registerOutput<String?>('userImpact');
  }

  /// Creates a typed reference to an existing [AssessmentMetadataInSubscription] resource.
  AssessmentMetadataInSubscription.reference(String urn)
    : super(
        'azure-native:security:AssessmentMetadataInSubscription',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    assessmentType = registerOutput<String>('assessmentType');
    azureApiVersion = registerOutput<String>('azureApiVersion');
    categories = registerOutput<List<String>?>(
      'categories',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    description = registerOutput<String?>('description');
    displayName = registerOutput<String>('displayName');
    implementationEffort = registerOutput<String?>('implementationEffort');
    name = registerOutput<String>('name');
    partnerData =
        registerOutput<SecurityAssessmentMetadataPartnerDataResponse?>(
          'partnerData',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            SecurityAssessmentMetadataPartnerDataResponse.fromMap,
          ),
        );
    plannedDeprecationDate = registerOutput<String?>('plannedDeprecationDate');
    policyDefinitionId = registerOutput<String>('policyDefinitionId');
    preview = registerOutput<bool?>('preview');
    publishDates =
        registerOutput<
          SecurityAssessmentMetadataPropertiesResponseResponsePublishDates?
        >(
          'publishDates',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            SecurityAssessmentMetadataPropertiesResponseResponsePublishDates
                .fromMap,
          ),
        );
    remediationDescription = registerOutput<String?>('remediationDescription');
    severity = registerOutput<String>('severity');
    tactics = registerOutput<List<String>?>(
      'tactics',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    techniques = registerOutput<List<String>?>(
      'techniques',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    threats = registerOutput<List<String>?>(
      'threats',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    type = registerOutput<String>('type');
    userImpact = registerOutput<String?>('userImpact');
  }
}
