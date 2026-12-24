// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainIdMapUiD({
  /// Sets the count of group ID mappings specified for the domain's identity management.
  required final pulumi.Input<double> count,

  /// Configures the starting GID for the group ID mapping in the domain.
  required final pulumi.Input<double> start,

  /// Sets the target GID for the group ID mapping in the domain.
  required final pulumi.Input<double> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'start': start, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeNumber),
      start: pulumi.decodeInput(map['start'], pulumi.decodeNumber),
      target: pulumi.decodeInput(map['target'], pulumi.decodeNumber),
    );
  }
}
