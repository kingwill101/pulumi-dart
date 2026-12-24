import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret provides a reference to entries in Secret Manager.
class const Secret({
  /// The resource name of the secret version in the format, format as: `projects/*/secrets/*/versions/*`.
  final pulumi.Input<String?>? secretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretVersion': ?secretVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
