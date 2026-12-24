// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_gateway_hub_internet_gateway.dart';

class const SecurityGatewayHub({
  /// Internet Gateway configuration.
  /// Structure is documented below.
  final pulumi.Input<SecurityGatewayHubInternetGateway?>? internetGateway,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGateway':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityGatewayHubInternetGateway,
            Map<String, dynamic>
          >(internetGateway, (value) => value.toMap()),
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGateway: pulumi.decodeOptionalObjectInput(
        map['internetGateway'],
        SecurityGatewayHubInternetGateway.fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
