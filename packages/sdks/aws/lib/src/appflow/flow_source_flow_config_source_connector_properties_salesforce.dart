// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesSalesforce({
  final pulumi.Input<String?>? dataTransferApi,

  /// Whether to enable dynamic fetching of new (recently added) fields in the Salesforce objects while running a flow.
  final pulumi.Input<bool?>? enableDynamicFieldUpdate,

  /// Whether to include deleted files in the flow run.
  final pulumi.Input<bool?>? includeDeletedRecords,
  required final pulumi.Input<String> object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTransferApi': ?dataTransferApi,
      'enableDynamicFieldUpdate': ?enableDynamicFieldUpdate,
      'includeDeletedRecords': ?includeDeletedRecords,
      'object': object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTransferApi: pulumi.decodeOptionalInput(
        map['dataTransferApi'],
        pulumi.decodeString,
      ),
      enableDynamicFieldUpdate: pulumi.decodeOptionalInput(
        map['enableDynamicFieldUpdate'],
        pulumi.decodeBool,
      ),
      includeDeletedRecords: pulumi.decodeOptionalInput(
        map['includeDeletedRecords'],
        pulumi.decodeBool,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
    );
  }
}
