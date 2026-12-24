// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetNetworkProfileIpConfigurationPublicIpAddressConfiguration({
  /// The domain name label for the DNS settings.
  required final pulumi.Input<String> domainNameLabel,

  /// The idle timeout in minutes. This value must be between 4 and 30.
  required final pulumi.Input<int> idleTimeout,

  /// The name of the public IP address configuration
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainNameLabel': domainNameLabel,
      'idleTimeout': idleTimeout,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainNameLabel: pulumi.decodeInput(
        map['domainNameLabel'],
        pulumi.decodeString,
      ),
      idleTimeout: pulumi.decodeInput(map['idleTimeout'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
