// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SaaSApplicationTemplate({
  /// Reference to the ApplicationTemplate resource, in the format
  /// `projects/{project}/locations/{location}/spaces/{space}/applicationTemplates/{applicationTemplate}`.
  required final pulumi.Input<String> applicationTemplate,

  /// Revision of the ApplicationTemplate to import, as a full resource name
  /// prefixed by `applicationTemplate`:
  /// `projects/{project}/locations/{location}/spaces/{space}/applicationTemplates/{applicationTemplate}/revisions/{revision}`.
  /// Changes to the revision trigger a new import. If empty, the service
  /// stores `applicationTemplate` but doesn't import it.
  final pulumi.Input<String?>? revision,

  /// (Output)
  /// Reference to the ongoing import and replication operation. Opaque for external usage.
  final pulumi.Input<String?>? syncOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationTemplate': applicationTemplate,
      'revision': ?revision,
      'syncOperation': ?syncOperation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationTemplate: pulumi.decodeInput(
        map['applicationTemplate'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      syncOperation: pulumi.decodeOptionalInput(
        map['syncOperation'],
        pulumi.decodeString,
      ),
    );
  }
}
