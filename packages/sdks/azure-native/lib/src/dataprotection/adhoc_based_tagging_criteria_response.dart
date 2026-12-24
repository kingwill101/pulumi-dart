// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_tag_response.dart';

/// Adhoc backup tagging criteria
class const AdhocBasedTaggingCriteriaResponse({
  /// Retention tag information
  final pulumi.Input<RetentionTagResponse?>? tagInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tagInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionTagResponse,
            Map<String, dynamic>
          >(tagInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagInfo: pulumi.decodeOptionalObjectInput(
        map['tagInfo'],
        RetentionTagResponse.fromMap,
      ),
    );
  }
}
