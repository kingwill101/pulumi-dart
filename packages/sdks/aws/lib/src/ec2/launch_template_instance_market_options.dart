// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_instance_market_options_spot_options.dart';

class const LaunchTemplateInstanceMarketOptions({
  /// The market type. Can be `spot`.
  final pulumi.Input<String?>? marketType,

  /// The options for [Spot Instance](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-spot-instances.html)
  final pulumi.Input<LaunchTemplateInstanceMarketOptionsSpotOptions?>?
  spotOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketType': ?marketType,
      'spotOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateInstanceMarketOptionsSpotOptions,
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
        LaunchTemplateInstanceMarketOptionsSpotOptions.fromMap,
      ),
    );
  }
}
