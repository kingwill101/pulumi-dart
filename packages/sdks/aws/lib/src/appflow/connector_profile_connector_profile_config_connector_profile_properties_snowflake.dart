// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfilePropertiesSnowflake({
  /// Name of the account.
  final pulumi.Input<String?>? accountName,

  /// Name of the Amazon S3 bucket associated with Snowflake.
  required final pulumi.Input<String> bucketName,

  /// Bucket path that refers to the Amazon S3 bucket associated with Snowflake.
  final pulumi.Input<String?>? bucketPrefix,

  /// Snowflake Private Link service name to be used for private data transfers.
  final pulumi.Input<String?>? privateLinkServiceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the Amazon S3 stage that was created while setting up an Amazon S3 stage in the Snowflake account. This is written in the following format: `&lt;Database&gt;.&lt;Schema&gt;.&lt;Stage Name&gt;`.
  required final pulumi.Input<String> stage,

  /// Name of the Snowflake warehouse.
  required final pulumi.Input<String> warehouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      'privateLinkServiceName': ?privateLinkServiceName,
      'region': ?region,
      'stage': stage,
      'warehouse': warehouse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      privateLinkServiceName: pulumi.decodeOptionalInput(
        map['privateLinkServiceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      warehouse: pulumi.decodeInput(map['warehouse'], pulumi.decodeString),
    );
  }
}
