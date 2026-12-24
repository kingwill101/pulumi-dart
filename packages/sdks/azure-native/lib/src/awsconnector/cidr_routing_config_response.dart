// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CidrRoutingConfig
class const CidrRoutingConfigResponse({
  /// &lt;p&gt;The CIDR collection ID.&lt;/p&gt;
  final pulumi.Input<String?>? collectionId,

  /// &lt;p&gt;The CIDR collection location name.&lt;/p&gt;
  final pulumi.Input<String?>? locationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': ?collectionId,
      'locationName': ?locationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeOptionalInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      locationName: pulumi.decodeOptionalInput(
        map['locationName'],
        pulumi.decodeString,
      ),
    );
  }
}
