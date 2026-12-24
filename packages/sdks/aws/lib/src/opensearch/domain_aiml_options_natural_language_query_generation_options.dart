// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainAimlOptionsNaturalLanguageQueryGenerationOptions({
  /// Desired state of the natural language query generation feature. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? desiredState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'desiredState': ?desiredState};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
    );
  }
}
