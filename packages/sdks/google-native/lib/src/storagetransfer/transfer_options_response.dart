// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_options_response.dart';

/// TransferOptions define the actions to be performed on objects in a transfer.
class const TransferOptionsResponse({
  /// Whether objects should be deleted from the source after they are transferred to the sink. **Note:** This option and delete_objects_unique_in_sink are mutually exclusive.
  required final pulumi.Input<bool> deleteObjectsFromSourceAfterTransfer,

  /// Whether objects that exist only in the sink should be deleted. **Note:** This option and delete_objects_from_source_after_transfer are mutually exclusive.
  required final pulumi.Input<bool> deleteObjectsUniqueInSink,

  /// Represents the selected metadata options for a transfer job.
  required final pulumi.Input<MetadataOptionsResponse> metadataOptions,

  /// When to overwrite objects that already exist in the sink. The default is that only objects that are different from the source are ovewritten. If true, all objects in the sink whose name matches an object in the source are overwritten with the source object.
  required final pulumi.Input<bool> overwriteObjectsAlreadyExistingInSink,

  /// When to overwrite objects that already exist in the sink. If not set, overwrite behavior is determined by overwrite_objects_already_existing_in_sink.
  required final pulumi.Input<String> overwriteWhen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteObjectsFromSourceAfterTransfer':
          deleteObjectsFromSourceAfterTransfer,
      'deleteObjectsUniqueInSink': deleteObjectsUniqueInSink,
      'metadataOptions':
          pulumi.Input.mapInputValue<
            MetadataOptionsResponse,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'overwriteObjectsAlreadyExistingInSink':
          overwriteObjectsAlreadyExistingInSink,
      'overwriteWhen': overwriteWhen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteObjectsFromSourceAfterTransfer: pulumi.decodeInput(
        map['deleteObjectsFromSourceAfterTransfer'],
        pulumi.decodeBool,
      ),
      deleteObjectsUniqueInSink: pulumi.decodeInput(
        map['deleteObjectsUniqueInSink'],
        pulumi.decodeBool,
      ),
      metadataOptions: pulumi.decodeObjectInput(
        map['metadataOptions'],
        MetadataOptionsResponse.fromMap,
      ),
      overwriteObjectsAlreadyExistingInSink: pulumi.decodeInput(
        map['overwriteObjectsAlreadyExistingInSink'],
        pulumi.decodeBool,
      ),
      overwriteWhen: pulumi.decodeInput(
        map['overwriteWhen'],
        pulumi.decodeString,
      ),
    );
  }
}
