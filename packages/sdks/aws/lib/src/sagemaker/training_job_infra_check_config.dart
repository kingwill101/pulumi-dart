// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobInfraCheckConfig({
  /// Whether to enable infrastructure health checks before training.
  final pulumi.Input<bool?>? enableInfraCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableInfraCheck': ?enableInfraCheck};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInfraCheck: pulumi.decodeOptionalInput(
        map['enableInfraCheck'],
        pulumi.decodeBool,
      ),
    );
  }
}
