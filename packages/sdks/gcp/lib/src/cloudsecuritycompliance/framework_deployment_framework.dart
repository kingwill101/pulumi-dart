// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrameworkDeploymentFramework({
  /// In the format:
  /// {parent}/locations/{location}/frameworks/{framework}
  required final pulumi.Input<String> framework,

  /// Major revision id of the framework.
  required final pulumi.Input<String> majorRevisionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'framework': framework,
      'majorRevisionId': majorRevisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      framework: pulumi.decodeInput(map['framework'], pulumi.decodeString),
      majorRevisionId: pulumi.decodeInput(
        map['majorRevisionId'],
        pulumi.decodeString,
      ),
    );
  }
}
