// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_binary_authorization_response.dart';
import 'google_cloud_run_v2_condition_response.dart';
import 'google_cloud_run_v2_revision_template_response.dart';
import 'google_cloud_run_v2_service_scaling_response.dart';
import 'google_cloud_run_v2_traffic_target_response.dart';
import 'google_cloud_run_v2_traffic_target_status_response.dart';

/// Result data returned by getService.
class const GetServiceRunV2Result({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects. Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected in new resources. All system annotations in v1 now have a corresponding field in v2 Service. This field follows Kubernetes annotations' namespacing, limits, and rules.
  final Map<String, String>? annotations,

  /// Settings for the Binary Authorization feature.
  final GoogleCloudRunV2BinaryAuthorizationResponse? binaryAuthorization,

  /// Arbitrary identifier for the API client.
  final String? client,

  /// Arbitrary version identifier for the API client.
  final String? clientVersion,

  /// The Conditions of all other associated sub-resources. They contain additional diagnostics information in case the Service does not reach its Serving state. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final List<GoogleCloudRunV2ConditionResponse>? conditions,

  /// The creation time.
  final String? createTime,

  /// Email address of the authenticated creator.
  final String? creator,

  /// One or more custom audiences that you want this service to support. Specify each custom audience as the full URL in a string. The custom audiences are encoded in the token and used to authenticate requests. For more information, see https://cloud.google.com/run/docs/configuring/custom-audiences.
  final List<String>? customAudiences,

  /// The deletion time.
  final String? deleteTime,

  /// User-provided description of the Service. This field currently has a 512-character limit.
  final String? description,

  /// A system-generated fingerprint for this version of the resource. May be used to detect modification conflict during updates.
  final String? etag,

  /// For a deleted resource, the time after which it will be permamently deleted.
  final String? expireTime,

  /// A number that monotonically increases every time the user modifies the desired state. Please note that unlike v1, this is an int64 value. As with most Google APIs, its JSON representation will be a `string` instead of an `integer`.
  final String? generation,

  /// Provides the ingress settings for this Service. On output, returns the currently observed ingress settings, or INGRESS_TRAFFIC_UNSPECIFIED if no revision is active.
  final String? ingress,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component, environment, state, etc. For more information, visit https://cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels. Cloud Run API v2 does not support labels with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected. All system labels in v1 now have a corresponding field in v2 Service.
  final Map<String, String>? labels,

  /// Email address of the last authenticated modifier.
  final String? lastModifier,

  /// Name of the last created revision. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final String? latestCreatedRevision,

  /// Name of the latest revision that is serving traffic. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final String? latestReadyRevision,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/terms/launch-stages). Cloud Run supports `ALPHA`, `BETA`, and `GA`. If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features. For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  final String? launchStage,

  /// The fully qualified name of this Service. In CreateServiceRequest, this field is ignored, and instead composed from CreateServiceRequest.parent and CreateServiceRequest.service_id. Format: projects/{project}/locations/{location}/services/{service_id}
  final String? name,

  /// The generation of this Service currently serving traffic. See comments in `reconciling` for additional information on reconciliation process in Cloud Run. Please note that unlike v1, this is an int64 value. As with most Google APIs, its JSON representation will be a `string` instead of an `integer`.
  final String? observedGeneration,

  /// Returns true if the Service is currently being acted upon by the system to bring it into the desired state. When a new Service is created, or an existing one is updated, Cloud Run will asynchronously perform all necessary steps to bring the Service to the desired serving state. This process is called reconciliation. While reconciliation is in process, `observed_generation`, `latest_ready_revison`, `traffic_statuses`, and `uri` will have transient values that might mismatch the intended state: Once reconciliation is over (and this field is false), there are two possible outcomes: reconciliation succeeded and the serving state matches the Service, or there was an error, and reconciliation failed. This state can be found in `terminal_condition.state`. If reconciliation succeeded, the following fields will match: `traffic` and `traffic_statuses`, `observed_generation` and `generation`, `latest_ready_revision` and `latest_created_revision`. If reconciliation failed, `traffic_statuses`, `observed_generation`, and `latest_ready_revision` will have the state of the last serving revision, or empty for newly created Services. Additional information on the failure can be found in `terminal_condition` and `conditions`.
  final bool? reconciling,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// Optional. Specifies service-level scaling settings
  final GoogleCloudRunV2ServiceScalingResponse? scaling,

  /// The template used to create revisions for this Service.
  final GoogleCloudRunV2RevisionTemplateResponse? template,

  /// The Condition of this Service, containing its readiness status, and detailed error information in case it did not reach a serving state. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final GoogleCloudRunV2ConditionResponse? terminalCondition,

  /// Specifies how to distribute traffic over a collection of Revisions belonging to the Service. If traffic is empty or not provided, defaults to 100% traffic to the latest `Ready` Revision.
  final List<GoogleCloudRunV2TrafficTargetResponse>? traffic,

  /// Detailed status information for corresponding traffic targets. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final List<GoogleCloudRunV2TrafficTargetStatusResponse>? trafficStatuses,

  /// Server assigned unique identifier for the trigger. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final String? uid,

  /// The last-modified time.
  final String? updateTime,

  /// The main URI in which this Service is serving traffic.
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorization': ?binaryAuthorization?.toMap(),
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudRunV2ConditionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'creator': ?creator,
      'customAudiences': ?customAudiences,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'etag': ?etag,
      'expireTime': ?expireTime,
      'generation': ?generation,
      'ingress': ?ingress,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedRevision': ?latestCreatedRevision,
      'latestReadyRevision': ?latestReadyRevision,
      'launchStage': ?launchStage,
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'reconciling': ?reconciling,
      'satisfiesPzs': ?satisfiesPzs,
      'scaling': ?scaling?.toMap(),
      'template': ?template?.toMap(),
      'terminalCondition': ?terminalCondition?.toMap(),
      'traffic': ?switch (traffic) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudRunV2TrafficTargetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'trafficStatuses': ?switch (trafficStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudRunV2TrafficTargetStatusResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorization: pulumi.decodeNullableObject(
        map['binaryAuthorization'],
        GoogleCloudRunV2BinaryAuthorizationResponse.fromMap,
      ),
      client: pulumi.decodeOptional(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2ConditionResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      customAudiences: pulumi.decodeOptional(
        map['customAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      ingress: pulumi.decodeOptional(map['ingress'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptional(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedRevision: pulumi.decodeOptional(
        map['latestCreatedRevision'],
        pulumi.decodeString,
      ),
      latestReadyRevision: pulumi.decodeOptional(
        map['latestReadyRevision'],
        pulumi.decodeString,
      ),
      launchStage: pulumi.decodeOptional(
        map['launchStage'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptional(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      scaling: pulumi.decodeNullableObject(
        map['scaling'],
        GoogleCloudRunV2ServiceScalingResponse.fromMap,
      ),
      template: pulumi.decodeNullableObject(
        map['template'],
        GoogleCloudRunV2RevisionTemplateResponse.fromMap,
      ),
      terminalCondition: pulumi.decodeNullableObject(
        map['terminalCondition'],
        GoogleCloudRunV2ConditionResponse.fromMap,
      ),
      traffic: pulumi.decodeOptional(
        map['traffic'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2TrafficTargetResponse.fromMap,
        ),
      ),
      trafficStatuses: pulumi.decodeOptional(
        map['trafficStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2TrafficTargetStatusResponse.fromMap,
        ),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
