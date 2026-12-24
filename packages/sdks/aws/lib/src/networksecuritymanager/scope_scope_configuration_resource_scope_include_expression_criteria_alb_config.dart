// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScopeScopeConfigurationResourceScopeIncludeExpressionCriteriaAlbConfig({
  /// IP address type. Valid values: `dualstack`, `dualstack-without-public-ipv4`, `ipv4`.
  final pulumi.Input<String?>? ipAddressType,

  /// Scheme. Valid values: `internal`, `internet-facing`.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ?ipAddressType,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
