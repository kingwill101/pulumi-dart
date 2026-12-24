// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordsExclusiveResourceRecordSetCidrRoutingConfig({
  /// CIDR collection ID.
  /// See the `aws.route53.CidrCollection` resource for more details.
  required final pulumi.Input<String> collectionId,

  /// CIDR collection location name.
  /// See the `aws.route53.CidrLocation` resource for more details.
  /// A `locationName` with an asterisk `"*"` can be used to create a default CIDR record.
  /// `collectionId` is still required for a default record.
  required final pulumi.Input<String> locationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'locationName': locationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      locationName: pulumi.decodeInput(
        map['locationName'],
        pulumi.decodeString,
      ),
    );
  }
}
