// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'simple_filter_response.dart';

/// Model that represents a query selector.
class const QuerySelectorResponse({
  /// Model that represents available filter types that can be applied to a targets list.
  final pulumi.Input<SimpleFilterResponse?>? filter,

  /// String of the selector ID.
  required final pulumi.Input<String> id,

  /// Azure Resource Graph (ARG) Query Language query for target resources.
  required final pulumi.Input<String> queryString,

  /// Subscription id list to scope resource query.
  required final pulumi.Input<List<String>> subscriptionIds,

  /// Enum of the selector type.
  /// Expected value is 'Query'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            SimpleFilterResponse,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': id,
      'queryString': queryString,
      'subscriptionIds': subscriptionIds,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        SimpleFilterResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      queryString: pulumi.decodeInput(map['queryString'], pulumi.decodeString),
      subscriptionIds: pulumi.decodeInput(
        map['subscriptionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
