// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_headers_policy_remove_headers_config_item.dart';

class const ResponseHeadersPolicyRemoveHeadersConfig({
  final pulumi.Input<List<ResponseHeadersPolicyRemoveHeadersConfigItem>?>?
  items,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResponseHeadersPolicyRemoveHeadersConfigItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  ResponseHeadersPolicyRemoveHeadersConfigItem,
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
          ResponseHeadersPolicyRemoveHeadersConfigItem.fromMap,
        ),
      ),
    );
  }
}
