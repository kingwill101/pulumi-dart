// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multi_region_access_point_routes_route.dart';

/// {@template pulumi_s3_control_multi_region_access_point_routes_multi_region_access_point_routes_args_doc}
/// The set of arguments for MultiRegionAccessPointRoutes.
/// {@endtemplate}
/// {@macro pulumi_s3_control_multi_region_access_point_routes_multi_region_access_point_routes_args_doc}
class const MultiRegionAccessPointRoutesArgs({
  /// AWS account ID for the owner of the Multi-Region Access Point. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? accountId,

  /// ARN of the Multi-Region Access Point.
  required final pulumi.Input<String> mrap,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Route configurations. At least one route must have a `trafficDialPercentage` of `100`. See `route` below.
  required final pulumi.Input<List<MultiRegionAccessPointRoutesRoute>> routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'mrap': mrap,
      'region': ?region,
      'routes':
          pulumi.Input.mapInputValue<
            List<MultiRegionAccessPointRoutesRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  MultiRegionAccessPointRoutesRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      mrap: pulumi.decodeInput(map['mrap'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(
          value,
          MultiRegionAccessPointRoutesRoute.fromMap,
        ),
      ),
    );
  }
}
