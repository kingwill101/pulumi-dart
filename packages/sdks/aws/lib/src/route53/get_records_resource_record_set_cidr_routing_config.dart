// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordsResourceRecordSetCidrRoutingConfig({
  /// The CIDR collection ID.
  required final pulumi.Input<String> collectionId,

  /// The CIDR collection location name.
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
