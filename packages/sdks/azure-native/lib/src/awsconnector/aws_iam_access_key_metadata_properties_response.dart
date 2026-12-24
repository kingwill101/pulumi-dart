// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_type_enum_value_response.dart';

/// Definition of awsIamAccessKeyMetadata
class const AwsIamAccessKeyMetadataPropertiesResponse({
  /// &lt;p&gt;The ID for this access key.&lt;/p&gt;
  final pulumi.Input<String?>? accessKeyId,

  /// &lt;p&gt;The date when the access key was created.&lt;/p&gt;
  final pulumi.Input<String?>? createDate,

  /// &lt;p&gt;The status of the access key. &lt;code&gt;Active&lt;/code&gt; means that the key is valid for API calls; &lt;code&gt;Inactive&lt;/code&gt; means it is not.&lt;/p&gt;
  final pulumi.Input<StatusTypeEnumValueResponse?>? status,

  /// &lt;p&gt;The name of the IAM user that the key is associated with.&lt;/p&gt;
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'createDate': ?createDate,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            StatusTypeEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      createDate: pulumi.decodeOptionalInput(
        map['createDate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        StatusTypeEnumValueResponse.fromMap,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
