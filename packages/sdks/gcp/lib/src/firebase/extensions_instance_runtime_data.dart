// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extensions_instance_runtime_data_fatal_error.dart';
import 'extensions_instance_runtime_data_processing_state.dart';

class const ExtensionsInstanceRuntimeData({
  /// The fatal error state for the extension instance
  /// Structure is documented below.
  final pulumi.Input<ExtensionsInstanceRuntimeDataFatalError?>? fatalError,

  /// The processing state for the extension instance
  /// Structure is documented below.
  final pulumi.Input<ExtensionsInstanceRuntimeDataProcessingState?>?
  processingState,

  /// The time of the last state update.
  final pulumi.Input<String?>? stateUpdateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fatalError':
          ?pulumi.Input.mapOptionalInputValue<
            ExtensionsInstanceRuntimeDataFatalError,
            Map<String, dynamic>
          >(fatalError, (value) => value.toMap()),
      'processingState':
          ?pulumi.Input.mapOptionalInputValue<
            ExtensionsInstanceRuntimeDataProcessingState,
            Map<String, dynamic>
          >(processingState, (value) => value.toMap()),
      'stateUpdateTime': ?stateUpdateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fatalError: pulumi.decodeOptionalObjectInput(
        map['fatalError'],
        ExtensionsInstanceRuntimeDataFatalError.fromMap,
      ),
      processingState: pulumi.decodeOptionalObjectInput(
        map['processingState'],
        ExtensionsInstanceRuntimeDataProcessingState.fromMap,
      ),
      stateUpdateTime: pulumi.decodeOptionalInput(
        map['stateUpdateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
