// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the mapping for SID to Environment/Applications.
class const SapLandscapeMonitorSidMappingResponse({
  /// Gets or sets the name of the grouping.
  final pulumi.Input<String?>? name,

  /// Gets or sets the list of SID's.
  final pulumi.Input<List<String>?>? topSid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'topSid': ?topSid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      topSid: pulumi.decodeOptionalInput(
        map['topSid'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
