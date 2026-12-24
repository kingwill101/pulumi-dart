// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorBackendPoolBackend({
  /// Location of the backend (IP address or FQDN)
  required final pulumi.Input<String> address,

  /// Specifies if the backend is enabled or not. Valid options are `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The value to use as the host header sent to the backend.
  required final pulumi.Input<String> hostHeader,

  /// The HTTP TCP port number. Possible values are between `1` - `65535`.
  required final pulumi.Input<int> httpPort,

  /// The HTTPS TCP port number. Possible values are between `1` - `65535`.
  required final pulumi.Input<int> httpsPort,

  /// Priority to use for load balancing. Higher priorities will not be used for load balancing if any lower priority backend is healthy. Defaults to `1`.
  final pulumi.Input<int?>? priority,

  /// Weight of this endpoint for load balancing purposes. Defaults to `50`.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'enabled': ?enabled,
      'hostHeader': hostHeader,
      'httpPort': httpPort,
      'httpsPort': httpsPort,
      'priority': ?priority,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostHeader: pulumi.decodeInput(map['hostHeader'], pulumi.decodeString),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeInput(map['httpsPort'], pulumi.decodeInt),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
