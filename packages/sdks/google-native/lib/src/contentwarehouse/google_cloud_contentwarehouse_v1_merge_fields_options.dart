// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options for merging updated fields.
class const GoogleCloudContentwarehouseV1MergeFieldsOptions({
  /// When merging message fields, the default behavior is to merge the content of two message fields together. If you instead want to use the field from the source message to replace the corresponding field in the destination message, set this flag to true. When this flag is set, specified submessage fields that are missing in source will be cleared in destination.
  final pulumi.Input<bool?>? replaceMessageFields,

  /// When merging repeated fields, the default behavior is to append entries from the source repeated field to the destination repeated field. If you instead want to keep only the entries from the source repeated field, set this flag to true. If you want to replace a repeated field within a message field on the destination message, you must set both replace_repeated_fields and replace_message_fields to true, otherwise the repeated fields will be appended.
  final pulumi.Input<bool?>? replaceRepeatedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replaceMessageFields': ?replaceMessageFields,
      'replaceRepeatedFields': ?replaceRepeatedFields,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replaceMessageFields: pulumi.decodeOptionalInput(
        map['replaceMessageFields'],
        pulumi.decodeBool,
      ),
      replaceRepeatedFields: pulumi.decodeOptionalInput(
        map['replaceRepeatedFields'],
        pulumi.decodeBool,
      ),
    );
  }
}
