// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_list_azure_data_transfer_approved_schemas_args_doc}
/// Arguments for listAzureDataTransferApprovedSchemas.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_list_azure_data_transfer_approved_schemas_args_doc}
class const ListAzureDataTransferApprovedSchemasArgs({
  /// The direction pipeline to filter approved schemas.
  final pulumi.Input<dynamic>? direction,

  /// The name of the pipeline to filter approved schemas.
  final pulumi.Input<String?>? pipeline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'pipeline': ?pipeline};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      pipeline: pulumi.decodeOptionalInput(
        map['pipeline'],
        pulumi.decodeString,
      ),
    );
  }
}
