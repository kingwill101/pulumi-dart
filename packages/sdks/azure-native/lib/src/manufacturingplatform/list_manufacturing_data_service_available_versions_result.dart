// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_version_response.dart';

/// Result data returned by listManufacturingDataServiceAvailableVersions.
class const ListManufacturingDataServiceAvailableVersionsResult({
  /// The list of versions
  final List<ApplicationVersionResponse>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationVersionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationVersionResponse.fromMap),
      ),
    );
  }
}
