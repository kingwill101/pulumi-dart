// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudGatewayClientAuthorization({
  /// Specifies the Spring Cloud Certificate IDs of the Spring Cloud Gateway.
  final pulumi.Input<List<String>?>? certificateIds,

  /// Specifies whether the client certificate verification is enabled.
  final pulumi.Input<bool?>? verificationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateIds': ?certificateIds,
      'verificationEnabled': ?verificationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateIds: pulumi.decodeOptionalInput(
        map['certificateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationEnabled: pulumi.decodeOptionalInput(
        map['verificationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
