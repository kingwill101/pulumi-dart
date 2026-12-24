// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The complete operation.
class const ConnectorMappingCompleteOperationResponse({
  /// The type of completion operation.
  final pulumi.Input<String?>? completionOperationType,

  /// The destination folder where files will be moved to once the import is done.
  final pulumi.Input<String?>? destinationFolder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionOperationType': ?completionOperationType,
      'destinationFolder': ?destinationFolder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionOperationType: pulumi.decodeOptionalInput(
        map['completionOperationType'],
        pulumi.decodeString,
      ),
      destinationFolder: pulumi.decodeOptionalInput(
        map['destinationFolder'],
        pulumi.decodeString,
      ),
    );
  }
}
