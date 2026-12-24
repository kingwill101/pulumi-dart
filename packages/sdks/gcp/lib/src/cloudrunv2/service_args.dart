// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_binary_authorization.dart';
import 'service_build_config.dart';
import 'service_multi_region_settings.dart';
import 'service_scaling.dart';
import 'service_template.dart';
import 'service_traffic.dart';

/// {@template pulumi_cloudrunv2_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_cloudrunv2_service_service_args_doc}
class const ServiceArgs({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  /// Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected in new resources.
  /// All system annotations in v1 now have a corresponding field in v2 Service.
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Settings for the Binary Authorization feature.
  /// Structure is documented below.
  final pulumi.Input<ServiceBinaryAuthorization?>? binaryAuthorization,

  /// Configuration for building a Cloud Run function.
  /// Structure is documented below.
  final pulumi.Input<ServiceBuildConfig?>? buildConfig,

  /// Arbitrary identifier for the API client.
  final pulumi.Input<String?>? client,

  /// Arbitrary version identifier for the API client.
  final pulumi.Input<String?>? clientVersion,

  /// One or more custom audiences that you want this service to support. Specify each custom audience as the full URL in a string. The custom audiences are encoded in the token and used to authenticate requests.
  /// For more information, see https://cloud.google.com/run/docs/configuring/custom-audiences.
  final pulumi.Input<List<String>?>? customAudiences,

  /// Disables public resolution of the default URI of this service.
  final pulumi.Input<bool?>? defaultUriDisabled,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the service. Defaults to true.
  /// When a`terraform destroy` or `pulumi up` would delete the service,
  /// the command will fail if this field is not set to false in Terraform state.
  /// When the field is set to true or unset in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the service will fail.
  /// When the field is set to false, deleting the service is allowed.
  final pulumi.Input<bool?>? deletionProtection,

  /// User-provided description of the Service. This field currently has a 512-character limit.
  final pulumi.Input<String?>? description,

  /// (Optional, Beta)
  /// The functional type of the Service. Declares the primary purpose of the workload so that it can be
  /// registered with [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features).
  /// Once set, this field cannot be changed or unset.
  /// A Service with `FUNCTIONAL_TYPE_AGENT` must also set `template.workload_identity_config.identity_type`
  /// to `IDENTITY_TYPE_AGENT_IDENTITY`.
  /// Possible values are: `FUNCTIONAL_TYPE_AGENT`, `FUNCTIONAL_TYPE_MCP_SERVER`.
  final pulumi.Input<String?>? functionalType,

  /// Used to enable/disable IAP for the cloud-run service.
  final pulumi.Input<bool?>? iapEnabled,

  /// Provides the ingress settings for this Service. On output, returns the currently observed ingress settings, or INGRESS_TRAFFIC_UNSPECIFIED if no revision is active.
  /// Possible values are: `INGRESS_TRAFFIC_ALL`, `INGRESS_TRAFFIC_INTERNAL_ONLY`, `INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER`.
  final pulumi.Input<String?>? ingress,

  /// Disables IAM permission check for run.routes.invoke for callers of this service. For more information, visit https://cloud.google.com/run/docs/securing/managing-access#invoker_check.
  final pulumi.Input<bool?>? invokerIamDisabled,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component,
  /// environment, state, etc. For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels.
  /// Cloud Run API v2 does not support labels with  `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected.
  /// All system labels in v1 now have a corresponding field in v2 Service.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/products#product-launch-stages). Cloud Run supports ALPHA, BETA, and GA.
  /// If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features.
  /// For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  /// Possible values are: `UNIMPLEMENTED`, `PRELAUNCH`, `EARLY_ACCESS`, `ALPHA`, `BETA`, `GA`, `DEPRECATED`.
  final pulumi.Input<String?>? launchStage,

  /// The location of the cloud run service
  required final pulumi.Input<String> location,

  /// Settings for creating a Multi-Region Service. Make sure to use region = 'global' when using them. For more information, visit https://cloud.google.com/run/docs/multiple-regions#deploy
  /// Structure is documented below.
  final pulumi.Input<ServiceMultiRegionSettings?>? multiRegionSettings,

  /// Name of the Service.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Scaling settings that apply to the whole service
  /// Structure is documented below.
  final pulumi.Input<ServiceScaling?>? scaling,

  /// Enables SSH access to the Service.
  final pulumi.Input<bool?>? sshEnabled,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The template used to create revisions for this Service.
  /// Structure is documented below.
  required final pulumi.Input<ServiceTemplate> template,

  /// Specifies how to distribute traffic over a collection of Revisions belonging to the Service. If traffic is empty or not provided, defaults to 100% traffic to the latest Ready Revision.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTraffic>?>? traffics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'client': ?client,
      'clientVersion': ?clientVersion,
      'customAudiences': ?customAudiences,
      'defaultUriDisabled': ?defaultUriDisabled,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'functionalType': ?functionalType,
      'iapEnabled': ?iapEnabled,
      'ingress': ?ingress,
      'invokerIamDisabled': ?invokerIamDisabled,
      'labels': ?labels,
      'launchStage': ?launchStage,
      'location': location,
      'multiRegionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMultiRegionSettings,
            Map<String, dynamic>
          >(multiRegionSettings, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'scaling':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceScaling,
            Map<String, dynamic>
          >(scaling, (value) => value.toMap()),
      'sshEnabled': ?sshEnabled,
      'tags': ?tags,
      'template':
          pulumi.Input.mapInputValue<ServiceTemplate, Map<String, dynamic>>(
            template,
            (value) => value.toMap(),
          ),
      'traffics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTraffic>,
            List<Map<String, dynamic>>
          >(
            traffics,
            (value) =>
                pulumi.Input.encodeList<ServiceTraffic, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        ServiceBinaryAuthorization.fromMap,
      ),
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        ServiceBuildConfig.fromMap,
      ),
      client: pulumi.decodeOptionalInput(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptionalInput(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      customAudiences: pulumi.decodeOptionalInput(
        map['customAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultUriDisabled: pulumi.decodeOptionalInput(
        map['defaultUriDisabled'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionalType: pulumi.decodeOptionalInput(
        map['functionalType'],
        pulumi.decodeString,
      ),
      iapEnabled: pulumi.decodeOptionalInput(
        map['iapEnabled'],
        pulumi.decodeBool,
      ),
      ingress: pulumi.decodeOptionalInput(map['ingress'], pulumi.decodeString),
      invokerIamDisabled: pulumi.decodeOptionalInput(
        map['invokerIamDisabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchStage: pulumi.decodeOptionalInput(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      multiRegionSettings: pulumi.decodeOptionalObjectInput(
        map['multiRegionSettings'],
        ServiceMultiRegionSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scaling: pulumi.decodeOptionalObjectInput(
        map['scaling'],
        ServiceScaling.fromMap,
      ),
      sshEnabled: pulumi.decodeOptionalInput(
        map['sshEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeObjectInput(
        map['template'],
        ServiceTemplate.fromMap,
      ),
      traffics: pulumi.decodeOptionalInput(
        map['traffics'],
        (value) => pulumi.decodeObjectList(value, ServiceTraffic.fromMap),
      ),
    );
  }
}
