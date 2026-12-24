// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'desired_configuration.dart';

/// Properties of the ManagedOps resource.
class const ManagedOpsProperties({
  /// Desired configuration input by the user.
  required final pulumi.Input<DesiredConfiguration> desiredConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredConfiguration':
          pulumi.Input.mapInputValue<
            DesiredConfiguration,
            Map<String, dynamic>
          >(desiredConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredConfiguration: pulumi.decodeObjectInput(
        map['desiredConfiguration'],
        DesiredConfiguration.fromMap,
      ),
    );
  }
}
