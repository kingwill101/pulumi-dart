// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attach_new_data_disk_options_response.dart';

/// Request body for adding a new or existing data disk to a virtual machine.
class const DataDiskPropertiesResponse({
  /// Specifies options to attach a new disk to the virtual machine.
  final pulumi.Input<AttachNewDataDiskOptionsResponse?>?
  attachNewDataDiskOptions,

  /// Specifies the existing lab disk id to attach to virtual machine.
  final pulumi.Input<String?>? existingLabDiskId,

  /// Caching option for a data disk (i.e. None, ReadOnly, ReadWrite).
  final pulumi.Input<String?>? hostCaching,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachNewDataDiskOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AttachNewDataDiskOptionsResponse,
            Map<String, dynamic>
          >(attachNewDataDiskOptions, (value) => value.toMap()),
      'existingLabDiskId': ?existingLabDiskId,
      'hostCaching': ?hostCaching,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachNewDataDiskOptions: pulumi.decodeOptionalObjectInput(
        map['attachNewDataDiskOptions'],
        AttachNewDataDiskOptionsResponse.fromMap,
      ),
      existingLabDiskId: pulumi.decodeOptionalInput(
        map['existingLabDiskId'],
        pulumi.decodeString,
      ),
      hostCaching: pulumi.decodeOptionalInput(
        map['hostCaching'],
        pulumi.decodeString,
      ),
    );
  }
}
