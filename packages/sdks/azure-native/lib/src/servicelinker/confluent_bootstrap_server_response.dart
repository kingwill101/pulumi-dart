// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The service properties when target service type is ConfluentBootstrapServer
class const ConfluentBootstrapServerResponse({
  /// The endpoint of service.
  final pulumi.Input<String?>? endpoint,

  /// The target service type.
  /// Expected value is 'ConfluentBootstrapServer'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': ?endpoint, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
