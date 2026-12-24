// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_filter.dart';

/// Definition of FilterGroup
class const FilterGroup({
  /// Property webhookFilter
  final pulumi.Input<WebhookFilter?>? webhookFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'webhookFilter':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookFilter,
            Map<String, dynamic>
          >(webhookFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhookFilter: pulumi.decodeOptionalObjectInput(
        map['webhookFilter'],
        WebhookFilter.fromMap,
      ),
    );
  }
}
