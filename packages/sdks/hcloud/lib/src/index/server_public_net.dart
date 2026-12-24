// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerPublicNet({
  final pulumi.Input<int?>? ipv4,
  final pulumi.Input<bool?>? ipv4Enabled,
  final pulumi.Input<int?>? ipv6,
  final pulumi.Input<bool?>? ipv6Enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4': ?ipv4,
      'ipv4Enabled': ?ipv4Enabled,
      'ipv6': ?ipv6,
      'ipv6Enabled': ?ipv6Enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeOptionalInput(map['ipv4'], pulumi.decodeInt),
      ipv4Enabled: pulumi.decodeOptionalInput(
        map['ipv4Enabled'],
        pulumi.decodeBool,
      ),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeInt),
      ipv6Enabled: pulumi.decodeOptionalInput(
        map['ipv6Enabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
