// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Timestamps about this resource according to a particular system.
class const GoogleCloudDatacatalogV1beta1SystemTimestampsResponse({
  /// The creation time of the resource within the given system.
  required final pulumi.Input<String> createTime,

  /// The expiration time of the resource within the given system. Currently only apllicable to BigQuery resources.
  required final pulumi.Input<String> expireTime,

  /// The last-modified time of the resource within the given system.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'expireTime': expireTime,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
