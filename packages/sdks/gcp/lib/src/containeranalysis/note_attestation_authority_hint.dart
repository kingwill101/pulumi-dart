// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NoteAttestationAuthorityHint({
  /// The human readable name of this Attestation Authority, for
  /// example "qa".
  required final pulumi.Input<String> humanReadableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'humanReadableName': humanReadableName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanReadableName: pulumi.decodeInput(
        map['humanReadableName'],
        pulumi.decodeString,
      ),
    );
  }
}
