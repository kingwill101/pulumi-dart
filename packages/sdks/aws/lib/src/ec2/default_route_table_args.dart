// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_route_table_route.dart';

/// {@template pulumi_ec2_default_route_table_default_route_table_args_doc}
/// The set of arguments for DefaultRouteTable.
/// {@endtemplate}
/// {@macro pulumi_ec2_default_route_table_default_route_table_args_doc}
class const DefaultRouteTableArgs({
  /// ID of the default route table.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> defaultRouteTableId,

  /// List of virtual gateways for propagation.
  final pulumi.Input<List<String>?>? propagatingVgws,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of objects. Detailed below
  final pulumi.Input<List<DefaultRouteTableRoute>?>? routes,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultRouteTableId': defaultRouteTableId,
      'propagatingVgws': ?propagatingVgws,
      'region': ?region,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefaultRouteTableRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  DefaultRouteTableRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultRouteTableId: pulumi.decodeInput(
        map['defaultRouteTableId'],
        pulumi.decodeString,
      ),
      propagatingVgws: pulumi.decodeOptionalInput(
        map['propagatingVgws'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, DefaultRouteTableRoute.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
