// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_app_endpoint_details_vpc.dart';

class const WebAppEndpointDetails({
  /// Block defining VPC configuration for hosting the web app endpoint within a VPC. See `vpc` Block below.
  final pulumi.Input<WebAppEndpointDetailsVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<
            WebAppEndpointDetailsVpc,
            Map<String, dynamic>
          >(vpc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpc: pulumi.decodeOptionalObjectInput(
        map['vpc'],
        WebAppEndpointDetailsVpc.fromMap,
      ),
    );
  }
}
