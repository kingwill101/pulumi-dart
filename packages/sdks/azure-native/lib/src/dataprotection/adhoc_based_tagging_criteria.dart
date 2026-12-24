// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_tag.dart';

/// Adhoc backup tagging criteria
class const AdhocBasedTaggingCriteria({
  /// Retention tag information
  final pulumi.Input<RetentionTag?>? tagInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tagInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionTag,
            Map<String, dynamic>
          >(tagInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagInfo: pulumi.decodeOptionalObjectInput(
        map['tagInfo'],
        RetentionTag.fromMap,
      ),
    );
  }
}
