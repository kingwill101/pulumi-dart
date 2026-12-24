// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainNameEndpointConfiguration({
  /// IP address types that can invoke a DomainName.
  required final pulumi.Input<String> ipAddressType,

  /// List of endpoint types.
  required final pulumi.Input<List<String>> types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddressType': ipAddressType, 'types': types};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
