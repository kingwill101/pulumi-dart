// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference.dart';

/// Staging info for execute data flow activity.
class const DataFlowStagingInfo({
  /// Folder path for staging blob. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? folderPath,

  /// Staging linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderPath': ?folderPath,
      'linkedService':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      linkedService: pulumi.decodeOptionalObjectInput(
        map['linkedService'],
        LinkedServiceReference.fromMap,
      ),
    );
  }
}
