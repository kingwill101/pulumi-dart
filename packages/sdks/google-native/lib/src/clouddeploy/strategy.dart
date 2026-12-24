// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary.dart';
import 'standard.dart';

/// Strategy contains deployment strategy information.
class const Strategy({
  /// Canary deployment strategy provides progressive percentage based deployments to a Target.
  final pulumi.Input<Canary?>? canary,

  /// Standard deployment strategy executes a single deploy and allows verifying the deployment.
  final pulumi.Input<Standard?>? standard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canary':
          ?pulumi.Input.mapOptionalInputValue<Canary, Map<String, dynamic>>(
            canary,
            (value) => value.toMap(),
          ),
      'standard':
          ?pulumi.Input.mapOptionalInputValue<Standard, Map<String, dynamic>>(
            standard,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canary: pulumi.decodeOptionalObjectInput(map['canary'], Canary.fromMap),
      standard: pulumi.decodeOptionalObjectInput(
        map['standard'],
        Standard.fromMap,
      ),
    );
  }
}
