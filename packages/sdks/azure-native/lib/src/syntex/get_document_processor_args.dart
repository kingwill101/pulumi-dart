// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_syntex_get_document_processor_args_doc}
/// Arguments for getDocumentProcessor.
/// {@endtemplate}
/// {@macro pulumi_syntex_get_document_processor_args_doc}
class const GetDocumentProcessorArgs({
  /// The name of document processor resource.
  required final pulumi.Input<String> processorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'processorName': processorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      processorName: pulumi.decodeInput(
        map['processorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
