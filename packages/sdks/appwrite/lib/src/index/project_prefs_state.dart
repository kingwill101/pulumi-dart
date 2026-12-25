import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectPrefs resources.
class const ProjectPrefsState({
  /// The preferences, as a JSON-encoded object, replacing any the project has. Use jsonencode to write it and jsondecode to read it. Keys are compared in any order and 1.0 equals 1, as Appwrite stores them. Appwrite stores at most 64 kB of JSON. `"{}"` removes every preference.
  final pulumi.Input<String?>? prefs,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefs': ?prefs, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefs: pulumi.decodeOptionalInput(map['prefs'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
