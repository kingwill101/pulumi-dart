// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the workflow trigger callback URL query parameters.
class const WorkflowTriggerListCallbackUrlQueriesResponse({
  /// The api version.
  final pulumi.Input<String?>? apiVersion,

  /// The SAS timestamp.
  final pulumi.Input<String?>? se,

  /// The SAS signature.
  final pulumi.Input<String?>? sig,

  /// The SAS permissions.
  final pulumi.Input<String?>? sp,

  /// The SAS version.
  final pulumi.Input<String?>? sv,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'se': ?se,
      'sig': ?sig,
      'sp': ?sp,
      'sv': ?sv,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      se: pulumi.decodeOptionalInput(map['se'], pulumi.decodeString),
      sig: pulumi.decodeOptionalInput(map['sig'], pulumi.decodeString),
      sp: pulumi.decodeOptionalInput(map['sp'], pulumi.decodeString),
      sv: pulumi.decodeOptionalInput(map['sv'], pulumi.decodeString),
    );
  }
}
