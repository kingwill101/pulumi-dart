import 'package:pulumi/pulumi.dart' as pulumi;

class const PointToPointVpnGatewayConnectionConfigurationVpnClientAddressPool({
  /// A list of CIDR Ranges which should be used as Address Prefixes.
  required final pulumi.Input<List<String>> addressPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressPrefixes': addressPrefixes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
