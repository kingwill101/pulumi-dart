// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Assignment metadata
class const MetadataAssignmentResponse({
  /// Deprecated assignment
  final pulumi.Input<bool?>? deprecated,

  /// The entities this metadata schema component gets applied to.
  final pulumi.Input<String?>? entity,

  /// Required assignment
  final pulumi.Input<bool?>? required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecated': ?deprecated,
      'entity': ?entity,
      'required': ?required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeBool,
      ),
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
    );
  }
}
