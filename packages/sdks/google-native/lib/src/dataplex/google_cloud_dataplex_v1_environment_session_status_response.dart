import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of sessions created for this environment.
class const GoogleCloudDataplexV1EnvironmentSessionStatusResponse({
  /// Queries over sessions to mark whether the environment is currently active or not
  required final pulumi.Input<bool> active,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'active': active};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(active: pulumi.decodeInput(map['active'], pulumi.decodeBool));
  }
}
