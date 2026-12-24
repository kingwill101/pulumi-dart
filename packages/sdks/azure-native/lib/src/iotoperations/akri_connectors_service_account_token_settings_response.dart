import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorsServiceAccountTokenSettings properties.
class const AkriConnectorsServiceAccountTokenSettingsResponse({
  /// The audience for the service account token.
  required final pulumi.Input<String> audience,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'audience': audience};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
    );
  }
}
