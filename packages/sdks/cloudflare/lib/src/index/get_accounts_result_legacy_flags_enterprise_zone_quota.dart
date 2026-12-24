// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountsResultLegacyFlagsEnterpriseZoneQuota({
  /// Number of additional Enterprise zones available. Returns 0 if the quota is not allocated or is exhausted.
  required final pulumi.Input<int> available,

  /// Current number of Enterprise zones.
  required final pulumi.Input<int> current,

  /// Maximum number of Enterprise zones allowed.
  required final pulumi.Input<int> maximum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'current': current,
      'maximum': maximum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeInt),
      current: pulumi.decodeInput(map['current'], pulumi.decodeInt),
      maximum: pulumi.decodeInput(map['maximum'], pulumi.decodeInt),
    );
  }
}
