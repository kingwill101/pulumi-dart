// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_headers_policy_custom_headers_config_item.dart';

class const ResponseHeadersPolicyCustomHeadersConfig({
  final pulumi.Input<List<ResponseHeadersPolicyCustomHeadersConfigItem>?>?
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponseHeadersPolicyCustomHeadersConfigItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  ResponseHeadersPolicyCustomHeadersConfigItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          ResponseHeadersPolicyCustomHeadersConfigItem.fromMap,
        ),
      ),
    );
  }
}
