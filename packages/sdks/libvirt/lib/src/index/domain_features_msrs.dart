// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesMsrs({
  /// Indicates whether unknown MSRs are allowed to be accessed by the guest.
  required final pulumi.Input<String> unknown,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'unknown': unknown};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unknown: pulumi.decodeInput(map['unknown'], pulumi.decodeString),
    );
  }
}
