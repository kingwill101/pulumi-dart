// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GrpcRouteRuleActionDestination({
  /// The URL of a BackendService to route traffic to.
  final pulumi.Input<String?>? serviceName,

  /// Specifies the proportion of requests forwarded to the backend referenced by the serviceName field.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceName': ?serviceName, 'weight': ?weight};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
