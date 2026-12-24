// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceControlledEgressConfig({
  /// List of fully qualified domain names to be added to the allowlist for
  /// outbound traffic.
  final pulumi.Input<List<String>?>? egressFqdns,

  /// Whether the Looker Marketplace is enabled.
  final pulumi.Input<bool?>? marketplaceEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressFqdns': ?egressFqdns,
      'marketplaceEnabled': ?marketplaceEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressFqdns: pulumi.decodeOptionalInput(
        map['egressFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      marketplaceEnabled: pulumi.decodeOptionalInput(
        map['marketplaceEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
