// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuMaxPhysAddr({
  /// Defines the number of bits that represent the maximum physical address.
  final pulumi.Input<double?>? bits,

  /// Sets an upper limit on the maximum physical address that can be used by the domain.
  final pulumi.Input<double?>? limit,

  /// Specifies the addressing mode that applies to the maximum physical address.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bits': ?bits, 'limit': ?limit, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bits: pulumi.decodeOptionalInput(map['bits'], pulumi.decodeNumber),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeNumber),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
