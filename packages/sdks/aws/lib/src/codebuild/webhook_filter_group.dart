// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_filter_group_filter.dart';

class const WebhookFilterGroup({
  /// A webhook filter for the group. See filter for details.
  final pulumi.Input<List<WebhookFilterGroupFilter>?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebhookFilterGroupFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  WebhookFilterGroupFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, WebhookFilterGroupFilter.fromMap),
      ),
    );
  }
}
