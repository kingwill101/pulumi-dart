// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spot_price_filter.dart';

/// {@template pulumi_ec2_get_spot_price_get_spot_price_args_doc}
/// Arguments for getSpotPrice.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_spot_price_get_spot_price_args_doc}
class const GetSpotPriceArgs({
  /// Availability zone in which to query Spot price information.
  final pulumi.Input<String?>? availabilityZone,

  /// One or more configuration blocks containing name-values filters. See the [EC2 API Reference](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeSpotPriceHistory.html) for supported filters. Detailed below.
  final pulumi.Input<List<GetSpotPriceFilter>?>? filters,

  /// Type of instance for which to query Spot Price information.
  final pulumi.Input<String?>? instanceType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetSpotPriceFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpotPriceFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': ?instanceType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSpotPriceFilter.fromMap),
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
