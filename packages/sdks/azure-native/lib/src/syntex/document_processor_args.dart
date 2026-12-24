// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_processor_properties.dart';

/// {@template pulumi_syntex_document_processor_args_doc}
/// The set of arguments for DocumentProcessor.
/// {@endtemplate}
/// {@macro pulumi_syntex_document_processor_args_doc}
class const DocumentProcessorArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of document processor resource.
  final pulumi.Input<String?>? processorName,

  /// Document processor properties.
  final pulumi.Input<DocumentProcessorProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'processorName': ?processorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DocumentProcessorProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      processorName: pulumi.decodeOptionalInput(
        map['processorName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DocumentProcessorProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
