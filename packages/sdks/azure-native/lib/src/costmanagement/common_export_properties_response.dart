// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_definition_response.dart';
import 'export_delivery_info_response.dart';
import 'export_execution_list_result_response.dart';

/// The common properties of the export.
class const CommonExportPropertiesResponse({
  /// Has the definition for the export.
  required final pulumi.Input<ExportDefinitionResponse> definition,

  /// Has delivery information for the export.
  required final pulumi.Input<ExportDeliveryInfoResponse> deliveryInfo,

  /// The format of the export being delivered. Currently only 'Csv' is supported.
  final pulumi.Input<String?>? format,

  /// If the export has an active schedule, provides an estimate of the next run time.
  required final pulumi.Input<String> nextRunTimeEstimate,

  /// If set to true, exported data will be partitioned by size and placed in a blob directory together with a manifest file. Note: this option is currently available only for Microsoft Customer Agreement commerce scopes.
  final pulumi.Input<bool?>? partitionData,

  /// If requested, has the most recent run history for the export.
  final pulumi.Input<ExportExecutionListResultResponse?>? runHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<
            ExportDefinitionResponse,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'deliveryInfo':
          pulumi.Input.mapInputValue<
            ExportDeliveryInfoResponse,
            Map<String, dynamic>
          >(deliveryInfo, (value) => value.toMap()),
      'format': ?format,
      'nextRunTimeEstimate': nextRunTimeEstimate,
      'partitionData': ?partitionData,
      'runHistory':
          ?pulumi.Input.mapOptionalInputValue<
            ExportExecutionListResultResponse,
            Map<String, dynamic>
          >(runHistory, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ExportDefinitionResponse.fromMap,
      ),
      deliveryInfo: pulumi.decodeObjectInput(
        map['deliveryInfo'],
        ExportDeliveryInfoResponse.fromMap,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      nextRunTimeEstimate: pulumi.decodeInput(
        map['nextRunTimeEstimate'],
        pulumi.decodeString,
      ),
      partitionData: pulumi.decodeOptionalInput(
        map['partitionData'],
        pulumi.decodeBool,
      ),
      runHistory: pulumi.decodeOptionalObjectInput(
        map['runHistory'],
        ExportExecutionListResultResponse.fromMap,
      ),
    );
  }
}
