// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination of the view data. This is optional. Currently only CSV format is supported.
class const FileDestinationResponse({
  /// Destination of the view data. Currently only CSV format is supported.
  final pulumi.Input<List<String>?>? fileFormats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileFormats': ?fileFormats};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileFormats: pulumi.decodeOptionalInput(
        map['fileFormats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
