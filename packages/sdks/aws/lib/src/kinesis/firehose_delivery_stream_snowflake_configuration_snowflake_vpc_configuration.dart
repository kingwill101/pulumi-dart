// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeVpcConfiguration({
  /// VPCE ID for Firehose to privately connect with Snowflake.
  required final pulumi.Input<String> privateLinkVpceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateLinkVpceId': privateLinkVpceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkVpceId: pulumi.decodeInput(
        map['privateLinkVpceId'],
        pulumi.decodeString,
      ),
    );
  }
}
