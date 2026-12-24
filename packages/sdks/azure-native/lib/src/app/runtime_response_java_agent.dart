// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_response_logging.dart';

/// Diagnostic capabilities achieved by java agent
class const RuntimeResponseJavaAgent({
  /// Enable java agent injection for the java app.
  final pulumi.Input<bool?>? enabled,

  /// Capabilities on the java logging scenario.
  final pulumi.Input<RuntimeResponseLogging?>? logging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeResponseLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        RuntimeResponseLogging.fromMap,
      ),
    );
  }
}
