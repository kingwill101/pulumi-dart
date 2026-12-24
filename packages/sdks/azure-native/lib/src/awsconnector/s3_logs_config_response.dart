// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_owner_access_enum_value_response.dart';
import 'logs_config_status_type_enum_value_response.dart';

/// Definition of S3LogsConfig
class const S3LogsConfigResponse({
  /// Property bucketOwnerAccess
  final pulumi.Input<BucketOwnerAccessEnumValueResponse?>? bucketOwnerAccess,

  /// &lt;p&gt; Set to true if you do not want your S3 build log output encrypted. By default S3 build logs are encrypted. &lt;/p&gt;
  final pulumi.Input<bool?>? encryptionDisabled,

  /// &lt;p&gt; The ARN of an S3 bucket and the path prefix for S3 logs. If your Amazon S3 bucket name is &lt;code&gt;my-bucket&lt;/code&gt;, and your path prefix is &lt;code&gt;build-log&lt;/code&gt;, then acceptable formats are &lt;code&gt;my-bucket/build-log&lt;/code&gt; or &lt;code&gt;arn:aws:s3:::my-bucket/build-log&lt;/code&gt;. &lt;/p&gt;
  final pulumi.Input<String?>? location,

  /// &lt;p&gt;The current status of the S3 build logs. Valid values are:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;ENABLED&lt;/code&gt;: S3 build logs are enabled for this build project.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;DISABLED&lt;/code&gt;: S3 build logs are not enabled for this build project.&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<LogsConfigStatusTypeEnumValueResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketOwnerAccess':
          ?pulumi.Input.mapOptionalInputValue<
            BucketOwnerAccessEnumValueResponse,
            Map<String, dynamic>
          >(bucketOwnerAccess, (value) => value.toMap()),
      'encryptionDisabled': ?encryptionDisabled,
      'location': ?location,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            LogsConfigStatusTypeEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketOwnerAccess: pulumi.decodeOptionalObjectInput(
        map['bucketOwnerAccess'],
        BucketOwnerAccessEnumValueResponse.fromMap,
      ),
      encryptionDisabled: pulumi.decodeOptionalInput(
        map['encryptionDisabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        LogsConfigStatusTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
