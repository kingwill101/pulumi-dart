// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_instance_market_options_spot_options.dart';

class const InstanceInstanceMarketOptions({
  /// Type of market for the instance. Valid values are `spot`, `capacity-block`, and `interruptible-capacity-reservation`. Use `interruptible-capacity-reservation` to launch instances into [interruptible Capacity Reservations](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/capacity-consumer-procedures.html). Defaults to `spot`. Required if `spotOptions` is specified.
  final pulumi.Input<String?>? marketType,

  /// Block to configure the options for Spot Instances. See Spot Options below for details on attributes.
  final pulumi.Input<InstanceInstanceMarketOptionsSpotOptions?>? spotOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketType': ?marketType,
      'spotOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceInstanceMarketOptionsSpotOptions,
            Map<String, dynamic>
          >(spotOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketType: pulumi.decodeOptionalInput(
        map['marketType'],
        pulumi.decodeString,
      ),
      spotOptions: pulumi.decodeOptionalObjectInput(
        map['spotOptions'],
        InstanceInstanceMarketOptionsSpotOptions.fromMap,
      ),
    );
  }
}
