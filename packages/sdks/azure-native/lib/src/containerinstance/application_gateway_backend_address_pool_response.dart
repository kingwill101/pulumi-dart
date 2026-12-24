// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NGroups application gateway backend address pool
class const ApplicationGatewayBackendAddressPoolResponse({
  /// The application gateway backend address pool ARM resource Id.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resource': ?resource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
