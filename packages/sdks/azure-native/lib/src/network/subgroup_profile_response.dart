// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subgroup profile of the interconnect group resource.
class const SubgroupProfileResponse({
  /// Scope of the subgroup profile.
  final pulumi.Input<String?>? scope,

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
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      vmSize: pulumi.decodeInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
