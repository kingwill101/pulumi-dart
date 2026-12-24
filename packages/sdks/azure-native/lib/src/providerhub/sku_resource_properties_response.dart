// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_setting_response.dart';

class const SkuResourcePropertiesResponse({
  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The sku settings.
  required final pulumi.Input<List<SkuSettingResponse>> skuSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'skuSettings':
          pulumi.Input.mapInputValue<
            List<SkuSettingResponse>,
            List<Map<String, dynamic>>
          >(
            skuSettings,
            (value) =>
                pulumi.Input.encodeList<
                  SkuSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      skuSettings: pulumi.decodeInput(
        map['skuSettings'],
        (value) => pulumi.decodeObjectList(value, SkuSettingResponse.fromMap),
      ),
    );
  }
}
