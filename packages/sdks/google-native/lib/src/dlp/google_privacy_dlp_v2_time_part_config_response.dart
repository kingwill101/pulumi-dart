// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For use with `Date`, `Timestamp`, and `TimeOfDay`, extract or preserve a portion of the value.
class const GooglePrivacyDlpV2TimePartConfigResponse({
  /// The part of the time to keep.
  required final pulumi.Input<String> partToExtract,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partToExtract': partToExtract};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partToExtract: pulumi.decodeInput(
        map['partToExtract'],
        pulumi.decodeString,
      ),
    );
  }
}
