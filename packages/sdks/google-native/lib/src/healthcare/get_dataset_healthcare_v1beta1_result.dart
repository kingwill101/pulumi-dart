// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataset.
class const GetDatasetHealthcareV1beta1Result({
  /// Resource name of the dataset, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}`.
  final String? name,

  /// The default timezone used by this dataset. Must be a either a valid IANA time zone name such as "America/New_York" or empty, which defaults to UTC. This is used for parsing times in resources, such as HL7 messages, where no explicit timezone is specified.
  final String? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'timeZone': ?timeZone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
    );
  }
}
