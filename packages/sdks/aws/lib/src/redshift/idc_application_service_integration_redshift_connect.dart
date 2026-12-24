// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdcApplicationServiceIntegrationRedshiftConnect({
  /// Determines whether the connect integration is enabled or disabled.
  required final pulumi.Input<String> authorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'authorization': authorization};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorization: pulumi.decodeInput(
        map['authorization'],
        pulumi.decodeString,
      ),
    );
  }
}
