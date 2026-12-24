// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for history tracking for FHIR resources.
class const ResourceVersionPolicyConfiguration({
  /// The default value for tracking history across all resources.
  final pulumi.Input<dynamic>? default_,

  /// A list of FHIR Resources and their version policy overrides.
  final pulumi.Input<Map<String, dynamic>?>? resourceTypeOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'resourceTypeOverrides': ?resourceTypeOverrides,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], (value) => value),
      resourceTypeOverrides: pulumi.decodeOptionalInput(
        map['resourceTypeOverrides'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
