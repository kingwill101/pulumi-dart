// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data.dart';
import 'datascan_data_discovery_spec.dart';
import 'datascan_data_documentation_spec.dart';
import 'datascan_data_profile_spec.dart';
import 'datascan_data_quality_spec.dart';
import 'datascan_execution_identity.dart';
import 'datascan_execution_spec.dart';

/// {@template pulumi_dataplex_datascan_datascan_args_doc}
/// The set of arguments for Datascan.
/// {@endtemplate}
/// {@macro pulumi_dataplex_datascan_datascan_args_doc}
class const DatascanArgs({
  /// The data source for DataScan.
  /// Structure is documented below.
  required final pulumi.Input<DatascanData> data,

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
  required final pulumi.Input<String> dataScanId,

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

  /// The identity to run the datascan. If not specified, defaults to the Dataplex Service Agent.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionIdentity?>? executionIdentity,

  /// DataScan execution settings.
  /// Structure is documented below.
  required final pulumi.Input<DatascanExecutionSpec> executionSpec,

  /// User-defined labels for the scan. A list of key-&gt;value pairs.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where the data scan should reside.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': pulumi.Input.mapInputValue<DatascanData, Map<String, dynamic>>(
        data,
        (value) => value.toMap(),
      ),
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
      'dataScanId': dataScanId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'executionIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionIdentity,
            Map<String, dynamic>
          >(executionIdentity, (value) => value.toMap()),
      'executionSpec':
          pulumi.Input.mapInputValue<
            DatascanExecutionSpec,
            Map<String, dynamic>
          >(executionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeObjectInput(map['data'], DatascanData.fromMap),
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
      dataScanId: pulumi.decodeInput(map['dataScanId'], pulumi.decodeString),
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
      executionIdentity: pulumi.decodeOptionalObjectInput(
        map['executionIdentity'],
        DatascanExecutionIdentity.fromMap,
      ),
      executionSpec: pulumi.decodeObjectInput(
        map['executionSpec'],
        DatascanExecutionSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
