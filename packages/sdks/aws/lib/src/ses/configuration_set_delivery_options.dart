// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetDeliveryOptions({
  /// Whether messages that use the configuration set are required to use TLS. If the value is `Require`, messages are only delivered if a TLS connection can be established. If the value is `Optional`, messages can be delivered in plain text if a TLS connection can't be established. Valid values: `Require` or `Optional`. Defaults to `Optional`.
  final pulumi.Input<String?>? tlsPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tlsPolicy': ?tlsPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tlsPolicy: pulumi.decodeOptionalInput(
        map['tlsPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
