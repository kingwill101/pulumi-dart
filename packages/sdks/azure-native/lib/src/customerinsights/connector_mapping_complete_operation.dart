// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'completion_operation_types.dart';

/// The complete operation.
class const ConnectorMappingCompleteOperation({
  /// The type of completion operation.
  final pulumi.Input<CompletionOperationTypes?>? completionOperationType,

  /// The destination folder where files will be moved to once the import is done.
  final pulumi.Input<String?>? destinationFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionOperationType':
          ?pulumi.Input.mapOptionalInputValue<CompletionOperationTypes, String>(
            completionOperationType,
            (value) => value.wireValue,
          ),
      'destinationFolder': ?destinationFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionOperationType: pulumi.decodeEnumOptionalInput(
        map['completionOperationType'],
        CompletionOperationTypes.fromValue,
      ),
      destinationFolder: pulumi.decodeOptionalInput(
        map['destinationFolder'],
        pulumi.decodeString,
      ),
    );
  }
}
