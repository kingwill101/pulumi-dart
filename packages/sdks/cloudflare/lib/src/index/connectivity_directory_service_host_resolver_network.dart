// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectivityDirectoryServiceHostResolverNetwork({
  final pulumi.Input<List<String>?>? resolverIps,
  required final pulumi.Input<String> tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resolverIps': ?resolverIps, 'tunnelId': tunnelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resolverIps: pulumi.decodeOptionalInput(
        map['resolverIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelId: pulumi.decodeInput(map['tunnelId'], pulumi.decodeString),
    );
  }
}
