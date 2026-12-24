// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_binary_authorization.dart';
import 'service_build_config.dart';
import 'service_condition.dart';
import 'service_multi_region_settings.dart';
import 'service_scaling.dart';
import 'service_template.dart';
import 'service_terminal_condition.dart';
import 'service_traffic.dart';
import 'service_traffic_status.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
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

  /// The Conditions of all other associated sub-resources. They contain additional diagnostics information in case the Service does not reach its Serving state. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceCondition>?>? conditions,

  /// The creation time.
  final pulumi.Input<String?>? createTime,

  /// Email address of the authenticated creator.
  final pulumi.Input<String?>? creator,

  /// One or more custom audiences that you want this service to support. Specify each custom audience as the full URL in a string. The custom audiences are encoded in the token and used to authenticate requests.
  /// For more information, see https://cloud.google.com/run/docs/configuring/custom-audiences.
  final pulumi.Input<List<String>?>? customAudiences,

  /// Disables public resolution of the default URI of this service.
  final pulumi.Input<bool?>? defaultUriDisabled,

  /// The deletion time.
  final pulumi.Input<String?>? deleteTime,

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

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// A system-generated fingerprint for this version of the resource. May be used to detect modification conflict during updates.
  final pulumi.Input<String?>? etag,

  /// For a deleted resource, the time after which it will be permanently deleted.
  final pulumi.Input<String?>? expireTime,

  /// (Optional, Beta)
  /// The functional type of the Service. Declares the primary purpose of the workload so that it can be
  /// registered with [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features).
  /// Once set, this field cannot be changed or unset.
  /// A Service with `FUNCTIONAL_TYPE_AGENT` must also set `template.workload_identity_config.identity_type`
  /// to `IDENTITY_TYPE_AGENT_IDENTITY`.
  /// Possible values are: `FUNCTIONAL_TYPE_AGENT`, `FUNCTIONAL_TYPE_MCP_SERVER`.
  final pulumi.Input<String?>? functionalType,

  /// A number that monotonically increases every time the user modifies the desired state. Please note that unlike v1, this is an int64 value. As with most Google APIs, its JSON representation will be a string instead of an integer.
  final pulumi.Input<String?>? generation,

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

  /// Email address of the last authenticated modifier.
  final pulumi.Input<String?>? lastModifier,

  /// Name of the last created revision. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  final pulumi.Input<String?>? latestCreatedRevision,

  /// Name of the latest revision that is serving traffic. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  final pulumi.Input<String?>? latestReadyRevision,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/products#product-launch-stages). Cloud Run supports ALPHA, BETA, and GA.
  /// If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features.
  /// For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  /// Possible values are: `UNIMPLEMENTED`, `PRELAUNCH`, `EARLY_ACCESS`, `ALPHA`, `BETA`, `GA`, `DEPRECATED`.
  final pulumi.Input<String?>? launchStage,

  /// The location of the cloud run service
  final pulumi.Input<String?>? location,

  /// Settings for creating a Multi-Region Service. Make sure to use region = 'global' when using them. For more information, visit https://cloud.google.com/run/docs/multiple-regions#deploy
  /// Structure is documented below.
  final pulumi.Input<ServiceMultiRegionSettings?>? multiRegionSettings,

  /// Name of the Service.
  final pulumi.Input<String?>? name,

  /// The generation of this Service currently serving traffic. See comments in reconciling for additional information on reconciliation process in Cloud Run. Please note that unlike v1, this is an int64 value. As with most Google APIs, its JSON representation will be a string instead of an integer.
  final pulumi.Input<String?>? observedGeneration,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Returns true if the Service is currently being acted upon by the system to bring it into the desired state.
  /// When a new Service is created, or an existing one is updated, Cloud Run will asynchronously perform all necessary steps to bring the Service to the desired serving state. This process is called reconciliation. While reconciliation is in process, observedGeneration, latest_ready_revison, trafficStatuses, and uri will have transient values that might mismatch the intended state: Once reconciliation is over (and this field is false), there are two possible outcomes: reconciliation succeeded and the serving state matches the Service, or there was an error, and reconciliation failed. This state can be found in terminalCondition.state.
  /// If reconciliation succeeded, the following fields will match: traffic and trafficStatuses, observedGeneration and generation, latestReadyRevision and latestCreatedRevision.
  /// If reconciliation failed, trafficStatuses, observedGeneration, and latestReadyRevision will have the state of the last serving revision, or empty for newly created Services. Additional information on the failure can be found in terminalCondition and conditions.
  final pulumi.Input<bool?>? reconciling,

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
  final pulumi.Input<ServiceTemplate?>? template,

  /// The Condition of this Service, containing its readiness status, and detailed error information in case it did not reach a serving state. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTerminalCondition>?>? terminalConditions,

  /// Detailed status information for corresponding traffic targets. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTrafficStatus>?>? trafficStatuses,

  /// Specifies how to distribute traffic over a collection of Revisions belonging to the Service. If traffic is empty or not provided, defaults to 100% traffic to the latest Ready Revision.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTraffic>?>? traffics,

  /// Server assigned unique identifier for the trigger. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final pulumi.Input<String?>? uid,

  /// The last-modified time.
  final pulumi.Input<String?>? updateTime,

  /// (Output)
  /// Displays the target URI.
  final pulumi.Input<String?>? uri,

  /// All URLs serving traffic for this Service.
  final pulumi.Input<List<String>?>? urls,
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
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<ServiceCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createTime': ?createTime,
      'creator': ?creator,
      'customAudiences': ?customAudiences,
      'defaultUriDisabled': ?defaultUriDisabled,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'functionalType': ?functionalType,
      'generation': ?generation,
      'iapEnabled': ?iapEnabled,
      'ingress': ?ingress,
      'invokerIamDisabled': ?invokerIamDisabled,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedRevision': ?latestCreatedRevision,
      'latestReadyRevision': ?latestReadyRevision,
      'launchStage': ?launchStage,
      'location': ?location,
      'multiRegionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceMultiRegionSettings,
            Map<String, dynamic>
          >(multiRegionSettings, (value) => value.toMap()),
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'scaling':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceScaling,
            Map<String, dynamic>
          >(scaling, (value) => value.toMap()),
      'sshEnabled': ?sshEnabled,
      'tags': ?tags,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'terminalConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTerminalCondition>,
            List<Map<String, dynamic>>
          >(
            terminalConditions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTerminalCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trafficStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTrafficStatus>,
            List<Map<String, dynamic>>
          >(
            trafficStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTrafficStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      'uid': ?uid,
      'updateTime': ?updateTime,
      'uri': ?uri,
      'urls': ?urls,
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
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ServiceCondition.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      customAudiences: pulumi.decodeOptionalInput(
        map['customAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultUriDisabled: pulumi.decodeOptionalInput(
        map['defaultUriDisabled'],
        pulumi.decodeBool,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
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
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      functionalType: pulumi.decodeOptionalInput(
        map['functionalType'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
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
      lastModifier: pulumi.decodeOptionalInput(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedRevision: pulumi.decodeOptionalInput(
        map['latestCreatedRevision'],
        pulumi.decodeString,
      ),
      latestReadyRevision: pulumi.decodeOptionalInput(
        map['latestReadyRevision'],
        pulumi.decodeString,
      ),
      launchStage: pulumi.decodeOptionalInput(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multiRegionSettings: pulumi.decodeOptionalObjectInput(
        map['multiRegionSettings'],
        ServiceMultiRegionSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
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
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        ServiceTemplate.fromMap,
      ),
      terminalConditions: pulumi.decodeOptionalInput(
        map['terminalConditions'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceTerminalCondition.fromMap),
      ),
      trafficStatuses: pulumi.decodeOptionalInput(
        map['trafficStatuses'],
        (value) => pulumi.decodeObjectList(value, ServiceTrafficStatus.fromMap),
      ),
      traffics: pulumi.decodeOptionalInput(
        map['traffics'],
        (value) => pulumi.decodeObjectList(value, ServiceTraffic.fromMap),
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      urls: pulumi.decodeOptionalInput(
        map['urls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
