// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLiveToken.
class const GetLiveTokenResult({
  /// JWT token for accessing live metrics stream data.
  final String? liveToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'liveToken': ?liveToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      liveToken: pulumi.decodeOptional(map['liveToken'], pulumi.decodeString),
    );
  }
}
