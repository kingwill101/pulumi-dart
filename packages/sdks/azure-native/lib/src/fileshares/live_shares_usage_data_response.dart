// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Usage data for live shares.
class const LiveSharesUsageDataResponse({
  /// The number of active file shares.
  required final pulumi.Input<int> fileShareCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileShareCount': fileShareCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShareCount: pulumi.decodeInput(
        map['fileShareCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
