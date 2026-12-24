// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_response.dart';
import 'standard_response.dart';

/// Strategy contains deployment strategy information.
class const StrategyResponse({
  /// Canary deployment strategy provides progressive percentage based deployments to a Target.
  required final pulumi.Input<CanaryResponse> canary,

  /// Standard deployment strategy executes a single deploy and allows verifying the deployment.
  required final pulumi.Input<StandardResponse> standard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canary':
          pulumi.Input.mapInputValue<CanaryResponse, Map<String, dynamic>>(
            canary,
            (value) => value.toMap(),
          ),
      'standard':
          pulumi.Input.mapInputValue<StandardResponse, Map<String, dynamic>>(
            standard,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canary: pulumi.decodeObjectInput(map['canary'], CanaryResponse.fromMap),
      standard: pulumi.decodeObjectInput(
        map['standard'],
        StandardResponse.fromMap,
      ),
    );
  }
}
