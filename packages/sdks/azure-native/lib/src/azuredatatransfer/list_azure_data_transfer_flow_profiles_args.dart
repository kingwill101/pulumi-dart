// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_list_azure_data_transfer_flow_profiles_args_doc}
/// Arguments for listAzureDataTransferFlowProfiles.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_list_azure_data_transfer_flow_profiles_args_doc}
class const ListAzureDataTransferFlowProfilesArgs({
  /// The name of the pipeline for which to retrieve associated FlowProfiles.
  final pulumi.Input<String?>? pipeline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pipeline': ?pipeline};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipeline: pulumi.decodeOptionalInput(
        map['pipeline'],
        pulumi.decodeString,
      ),
    );
  }
}
