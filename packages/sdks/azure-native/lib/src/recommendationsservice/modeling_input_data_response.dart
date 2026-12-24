// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration to raw CDM data to be used as Modeling resource input.
class const ModelingInputDataResponse({
  /// Connection string to raw input data.
  final pulumi.Input<String?>? connectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectionString': ?connectionString};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
