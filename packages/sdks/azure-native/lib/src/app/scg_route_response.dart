// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Spring Cloud Gateway route definition
class const ScgRouteResponse({
  /// Filters of the route
  final pulumi.Input<List<String>?>? filters,

  /// Id of the route
  required final pulumi.Input<String> id,

  /// Order of the route
  final pulumi.Input<double?>? order,

  /// Predicates of the route
  final pulumi.Input<List<String>?>? predicates,

  /// Uri of the route
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?filters,
      'id': id,
      'order': ?order,
      'predicates': ?predicates,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeNumber),
      predicates: pulumi.decodeOptionalInput(
        map['predicates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
