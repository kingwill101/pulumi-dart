// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an appliance version.
class const ApplianceVersionResponseVmmigrationV1alpha1({
  /// Determine whether it's critical to upgrade the appliance to this version.
  required final pulumi.Input<bool> critical,

  /// Link to a page that contains the version release notes.
  required final pulumi.Input<String> releaseNotesUri,

  /// A link for downloading the version.
  required final pulumi.Input<String> uri,

  /// The appliance version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': critical,
      'releaseNotesUri': releaseNotesUri,
      'uri': uri,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeInput(map['critical'], pulumi.decodeBool),
      releaseNotesUri: pulumi.decodeInput(
        map['releaseNotesUri'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
