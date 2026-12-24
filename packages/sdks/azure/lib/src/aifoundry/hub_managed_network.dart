// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubManagedNetwork({
  /// The isolation mode of the AI Foundry Hub. Possible values are `Disabled`, `AllowOnlyApprovedOutbound`, and `AllowInternetOutbound`.
  final pulumi.Input<String?>? isolationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isolationMode': ?isolationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isolationMode: pulumi.decodeOptionalInput(
        map['isolationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
