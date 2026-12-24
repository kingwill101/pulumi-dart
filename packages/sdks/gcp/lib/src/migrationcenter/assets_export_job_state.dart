// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assets_export_job_condition.dart';
import 'assets_export_job_performance_data.dart';
import 'assets_export_job_recent_execution.dart';
import 'assets_export_job_signed_uri_destination.dart';

/// Input properties used for looking up and filtering AssetsExportJob resources.
class const AssetsExportJobState({
  /// The ID to use for the asset export job.
  final pulumi.Input<String?>? assetsExportJobId,

  /// Conditions for selecting assets to export.
  /// Structure is documented below.
  final pulumi.Input<AssetsExportJobCondition?>? condition,

  /// Resource creation time.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Configuration for asset inventory details exports.
  final pulumi.Input<List<Map<String, dynamic>>?>? inventories,

  /// Labels as key value pairs.
  /// Labels must meet the following constraints:
  /// * Keys and values can contain only lowercase letters, numeric characters,
  /// underscores, and dashes.
  /// * All characters must use UTF-8 encoding, and international characters are
  /// allowed.
  /// * Keys must start with a lowercase letter or international character.
  /// * Each resource is limited to a maximum of 64 labels.
  /// Both keys and values are additionally constrained to be &lt;= 128 bytes.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. Resource name.
  final pulumi.Input<String?>? name,

  /// Configuration for network dependencies exports.
  final pulumi.Input<List<Map<String, dynamic>>?>? networkDependencies,

  /// Configuration for performance data exports.
  /// Structure is documented below.
  final pulumi.Input<AssetsExportJobPerformanceData?>? performanceData,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Recent non expired executions of the job.
  /// Structure is documented below.
  final pulumi.Input<List<AssetsExportJobRecentExecution>?>? recentExecutions,

  /// When this value is set to 'true' the response will include all assets,
  /// including those that are hidden.
  final pulumi.Input<bool?>? showHidden,

  /// Signed URI destination configuration.
  /// Structure is documented below.
  final pulumi.Input<AssetsExportJobSignedUriDestination?>?
  signedUriDestination,

  /// Resource update time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetsExportJobId': ?assetsExportJobId,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            AssetsExportJobCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'inventories': ?inventories,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'networkDependencies': ?networkDependencies,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            AssetsExportJobPerformanceData,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'recentExecutions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AssetsExportJobRecentExecution>,
            List<Map<String, dynamic>>
          >(
            recentExecutions,
            (value) =>
                pulumi.Input.encodeList<
                  AssetsExportJobRecentExecution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'showHidden': ?showHidden,
      'signedUriDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AssetsExportJobSignedUriDestination,
            Map<String, dynamic>
          >(signedUriDestination, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetsExportJobId: pulumi.decodeOptionalInput(
        map['assetsExportJobId'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        AssetsExportJobCondition.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      inventories: pulumi.decodeOptionalInput(
        map['inventories'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkDependencies: pulumi.decodeOptionalInput(
        map['networkDependencies'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        AssetsExportJobPerformanceData.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recentExecutions: pulumi.decodeOptionalInput(
        map['recentExecutions'],
        (value) => pulumi.decodeObjectList(
          value,
          AssetsExportJobRecentExecution.fromMap,
        ),
      ),
      showHidden: pulumi.decodeOptionalInput(
        map['showHidden'],
        pulumi.decodeBool,
      ),
      signedUriDestination: pulumi.decodeOptionalObjectInput(
        map['signedUriDestination'],
        AssetsExportJobSignedUriDestination.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
