// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains the alias and the aliased resource name of processor version.
class const GoogleCloudDocumentaiV1beta3ProcessorVersionAliasResponse({
  /// The alias in the form of `processor_version` resource name.
  required final pulumi.Input<String> alias,

  /// The resource name of aliased processor version.
  required final pulumi.Input<String> processorVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'processorVersion': processorVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      processorVersion: pulumi.decodeInput(
        map['processorVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
