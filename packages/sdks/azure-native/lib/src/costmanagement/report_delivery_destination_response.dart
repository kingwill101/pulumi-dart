// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The destination information for the delivery of the report.
class const ReportDeliveryDestinationResponse({
  /// The name of the container where reports will be uploaded.
  required final pulumi.Input<String> container,

  /// The resource id of the storage account where reports will be delivered.
  required final pulumi.Input<String> resourceId,

  /// The name of the directory where reports will be uploaded.
  final pulumi.Input<String?>? rootFolderPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container': container,
      'resourceId': resourceId,
      'rootFolderPath': ?rootFolderPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeInput(map['container'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      rootFolderPath: pulumi.decodeOptionalInput(
        map['rootFolderPath'],
        pulumi.decodeString,
      ),
    );
  }
}
