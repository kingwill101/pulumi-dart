// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExternalDatasetReference({
  /// [Required] The connection id that is used to access the external_source. Format: projects/{project_id}/locations/{location_id}/connections/{connection_id}
  final pulumi.Input<String?>? connection,

  /// [Required] External source that backs this dataset.
  final pulumi.Input<String?>? externalSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection': ?connection,
      'externalSource': ?externalSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalInput(
        map['connection'],
        pulumi.decodeString,
      ),
      externalSource: pulumi.decodeOptionalInput(
        map['externalSource'],
        pulumi.decodeString,
      ),
    );
  }
}
