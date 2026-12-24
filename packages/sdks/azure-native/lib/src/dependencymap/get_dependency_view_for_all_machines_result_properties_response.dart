// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing properties returned upon successful completion of the export dependencies asynchronous operation.
class const GetDependencyViewForAllMachinesResultPropertiesResponse({
  /// The SAS URI of the blob containing the layout file for the multi-server view.
  required final pulumi.Input<String> layoutFileSasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'layoutFileSasUrl': layoutFileSasUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      layoutFileSasUrl: pulumi.decodeInput(
        map['layoutFileSasUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
