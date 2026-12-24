// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Self-hosted integration runtime.
class const SelfHostedIntegrationRuntimeResponse({
  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// Linked integration runtime type from data factory
  final pulumi.Input<dynamic>? linkedInfo,

  /// The type of integration runtime.
  /// Expected value is 'SelfHosted'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'linkedInfo': ?linkedInfo,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkedInfo: pulumi.decodeOptionalInput(
        map['linkedInfo'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
