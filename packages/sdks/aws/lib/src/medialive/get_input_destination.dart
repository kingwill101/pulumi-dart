// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_input_destination_vpc.dart';

class const GetInputDestination({
  /// IP address.
  required final pulumi.Input<String> ip,

  /// Port.
  required final pulumi.Input<String> port,

  /// URL where the stream is pulled from.
  required final pulumi.Input<String> url,

  /// VPC settings. See `destinations.vpc` Block for more details.
  required final pulumi.Input<List<GetInputDestinationVpc>> vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ip,
      'port': port,
      'url': url,
      'vpcs':
          pulumi.Input.mapInputValue<
            List<GetInputDestinationVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInputDestinationVpc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      vpcs: pulumi.decodeInput(
        map['vpcs'],
        (value) =>
            pulumi.decodeObjectList(value, GetInputDestinationVpc.fromMap),
      ),
    );
  }
}
