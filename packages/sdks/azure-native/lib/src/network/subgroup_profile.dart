// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subgroup profile of the interconnect group resource.
class const SubgroupProfile({
  /// Scope of the subgroup profile.
  final pulumi.Input<dynamic>? scope,

  /// Size of the subgroup profile.
  final pulumi.Input<int?>? size,

  /// VM size of the subgroup profile.
  required final pulumi.Input<String> vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': ?scope, 'size': ?size, 'vmSize': vmSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
