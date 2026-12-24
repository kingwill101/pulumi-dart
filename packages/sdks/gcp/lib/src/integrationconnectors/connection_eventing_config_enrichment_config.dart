// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionEventingConfigEnrichmentConfig({
  /// Append ACL to the event.
  final pulumi.Input<bool?>? appendAcl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'appendAcl': ?appendAcl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendAcl: pulumi.decodeOptionalInput(
        map['appendAcl'],
        pulumi.decodeBool,
      ),
    );
  }
}
