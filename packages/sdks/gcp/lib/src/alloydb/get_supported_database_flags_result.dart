// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_supported_database_flags_supported_database_flag.dart';

/// Result data returned by getSupportedDatabaseFlags.
class const GetSupportedDatabaseFlagsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// Contains a list of `flag`, which contains the details about a particular flag.
  final List<GetSupportedDatabaseFlagsSupportedDatabaseFlag>?
  supportedDatabaseFlags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'supportedDatabaseFlags': ?switch (supportedDatabaseFlags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSupportedDatabaseFlagsSupportedDatabaseFlag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      supportedDatabaseFlags: pulumi.decodeOptional(
        map['supportedDatabaseFlags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSupportedDatabaseFlagsSupportedDatabaseFlag.fromMap,
        ),
      ),
    );
  }
}
