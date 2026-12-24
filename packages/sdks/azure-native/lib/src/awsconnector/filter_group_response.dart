// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_filter_response.dart';

/// Definition of FilterGroup
class const FilterGroupResponse({
  /// Property webhookFilter
  final pulumi.Input<WebhookFilterResponse?>? webhookFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'webhookFilter':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookFilterResponse,
            Map<String, dynamic>
          >(webhookFilter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhookFilter: pulumi.decodeOptionalObjectInput(
        map['webhookFilter'],
        WebhookFilterResponse.fromMap,
      ),
    );
  }
}
