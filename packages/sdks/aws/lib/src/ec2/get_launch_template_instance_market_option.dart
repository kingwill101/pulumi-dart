// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_instance_market_option_spot_option.dart';

class const GetLaunchTemplateInstanceMarketOption({
  required final pulumi.Input<String> marketType,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceMarketOptionSpotOption>
  >
  spotOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketType': marketType,
      'spotOptions':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceMarketOptionSpotOption>,
            List<Map<String, dynamic>>
          >(
            spotOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceMarketOptionSpotOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketType: pulumi.decodeInput(map['marketType'], pulumi.decodeString),
      spotOptions: pulumi.decodeInput(
        map['spotOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceMarketOptionSpotOption.fromMap,
        ),
      ),
    );
  }
}
