// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_setting.dart';

class const SkuResourceProperties({
  /// The sku settings.
  required final pulumi.Input<List<SkuSetting>> skuSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skuSettings':
          pulumi.Input.mapInputValue<
            List<SkuSetting>,
            List<Map<String, dynamic>>
          >(
            skuSettings,
            (value) =>
                pulumi.Input.encodeList<SkuSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skuSettings: pulumi.decodeInput(
        map['skuSettings'],
        (value) => pulumi.decodeObjectList(value, SkuSetting.fromMap),
      ),
    );
  }
}
