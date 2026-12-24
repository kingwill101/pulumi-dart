// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_words_list_response.dart';

/// Definition of Criteria
class const CriteriaResponse({
  /// The S3 object key for the AllowList.
  final pulumi.Input<String?>? regex,

  /// The S3 location for the AllowList.
  final pulumi.Input<S3WordsListResponse?>? s3WordsList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regex': ?regex,
      's3WordsList':
          ?pulumi.Input.mapOptionalInputValue<
            S3WordsListResponse,
            Map<String, dynamic>
          >(s3WordsList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
      s3WordsList: pulumi.decodeOptionalObjectInput(
        map['s3WordsList'],
        S3WordsListResponse.fromMap,
      ),
    );
  }
}
