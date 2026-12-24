// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CustomProviderResourceType({
  /// Specifies the endpoint of the route definition.
  required final pulumi.Input<String> endpoint,

  /// Specifies the name of the route definition.
  required final pulumi.Input<String> name,

  /// The routing type that is supported for the resource request. Valid values are `Proxy` and `Proxy,Cache`. Defaults to `Proxy`.
  final pulumi.Input<String?>? routingType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'name': name,
      'routingType': ?routingType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routingType: pulumi.decodeOptionalInput(
        map['routingType'],
        pulumi.decodeString,
      ),
    );
  }
}
