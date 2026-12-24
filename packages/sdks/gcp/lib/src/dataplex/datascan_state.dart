// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data.dart';
import 'datascan_data_discovery_spec.dart';
import 'datascan_data_documentation_spec.dart';
import 'datascan_data_profile_spec.dart';
import 'datascan_data_quality_spec.dart';
import 'datascan_execution_identity.dart';
import 'datascan_execution_spec.dart';
import 'datascan_execution_status.dart';

/// Input properties used for looking up and filtering Datascan resources.
class const DatascanState({
  /// The time when the scan was created.
  final pulumi.Input<String?>? createTime,

  /// The data source for DataScan.
  /// Structure is documented below.
  final pulumi.Input<DatascanData?>? data,

  /// DataDiscoveryScan related setting.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataDiscoverySpec?>? dataDiscoverySpec,

  /// DataDocumentationScan related setting.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataDocumentationSpec?>? dataDocumentationSpec,

  /// DataProfileScan related setting.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataProfileSpec?>? dataProfileSpec,

  /// DataQualityScan related setting.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpec?>? dataQualitySpec,

  /// DataScan identifier. Must contain only lowercase letters, numbers and hyphens. Must start with a letter. Must end with a number or a letter.
  final pulumi.Input<String?>? dataScanId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the scan.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The identity to run the datascan. If not specified, defaults to the Dataplex Service Agent.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionIdentity?>? executionIdentity,

  /// DataScan execution settings.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionSpec?>? executionSpec,

  /// Status of the data scan execution.
  /// Structure is documented below.
  final pulumi.Input<List<DatascanExecutionStatus>?>? executionStatuses,

  /// User-defined labels for the scan. A list of key-&gt;value pairs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the data scan should reside.
  final pulumi.Input<String?>? location,

  /// The relative resource name of the scan, of the form: projects/{project}/locations/{locationId}/dataScans/{datascan_id}, where project refers to a projectId or projectNumber and locationId refers to a GCP region.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Current state of the DataScan.
  final pulumi.Input<String?>? state,

  /// The type of DataScan.
  final pulumi.Input<String?>? type,

  /// System generated globally unique ID for the scan. This ID will be different if the scan is deleted and re-created with the same name.
  final pulumi.Input<String?>? uid,

  /// The time when the scan was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'data':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanData,
            Map<String, dynamic>
          >(data, (value) => value.toMap()),
      'dataDiscoverySpec':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataDiscoverySpec,
            Map<String, dynamic>
          >(dataDiscoverySpec, (value) => value.toMap()),
      'dataDocumentationSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataDocumentationSpec,
            Map<String, dynamic>
          >(dataDocumentationSpec, (value) => value.toMap()),
      'dataProfileSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataProfileSpec,
            Map<String, dynamic>
          >(dataProfileSpec, (value) => value.toMap()),
      'dataQualitySpec':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpec,
            Map<String, dynamic>
          >(dataQualitySpec, (value) => value.toMap()),
      'dataScanId': ?dataScanId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'executionIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionIdentity,
            Map<String, dynamic>
          >(executionIdentity, (value) => value.toMap()),
      'executionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionSpec,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'executionStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatascanExecutionStatus>,
            List<Map<String, dynamic>>
          >(
            executionStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  DatascanExecutionStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalObjectInput(map['data'], DatascanData.fromMap),
      dataDiscoverySpec: pulumi.decodeOptionalObjectInput(
        map['dataDiscoverySpec'],
        DatascanDataDiscoverySpec.fromMap,
      ),
      dataDocumentationSpec: pulumi.decodeOptionalObjectInput(
        map['dataDocumentationSpec'],
        DatascanDataDocumentationSpec.fromMap,
      ),
      dataProfileSpec: pulumi.decodeOptionalObjectInput(
        map['dataProfileSpec'],
        DatascanDataProfileSpec.fromMap,
      ),
      dataQualitySpec: pulumi.decodeOptionalObjectInput(
        map['dataQualitySpec'],
        DatascanDataQualitySpec.fromMap,
      ),
      dataScanId: pulumi.decodeOptionalInput(
        map['dataScanId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      executionIdentity: pulumi.decodeOptionalObjectInput(
        map['executionIdentity'],
        DatascanExecutionIdentity.fromMap,
      ),
      executionSpec: pulumi.decodeOptionalObjectInput(
        map['executionSpec'],
        DatascanExecutionSpec.fromMap,
      ),
      executionStatuses: pulumi.decodeOptionalInput(
        map['executionStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, DatascanExecutionStatus.fromMap),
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
