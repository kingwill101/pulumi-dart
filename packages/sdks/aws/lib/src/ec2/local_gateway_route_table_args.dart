// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_gateway_route_table_timeouts.dart';

/// {@template pulumi_ec2_local_gateway_route_table_local_gateway_route_table_args_doc}
/// The set of arguments for LocalGatewayRouteTable.
/// {@endtemplate}
/// {@macro pulumi_ec2_local_gateway_route_table_local_gateway_route_table_args_doc}
class const LocalGatewayRouteTableArgs({
  /// Identifier of the EC2 Local Gateway.
  required final pulumi.Input<String> localGatewayId,

  /// Mode of the Local Gateway Route Table. Valid values: `direct-vpc-routing`, `coip`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> mode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<LocalGatewayRouteTableTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localGatewayId': localGatewayId,
      'mode': mode,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            LocalGatewayRouteTableTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localGatewayId: pulumi.decodeInput(
        map['localGatewayId'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        LocalGatewayRouteTableTimeouts.fromMap,
      ),
    );
  }
}
