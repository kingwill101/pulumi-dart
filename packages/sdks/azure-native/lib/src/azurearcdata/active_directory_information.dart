// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keytab_information.dart';

/// Active Directory information that related to the resource.
class const ActiveDirectoryInformation({
  /// Keytab information that is used for the Sql Managed Instance when Active Directory authentication is used.
  final pulumi.Input<KeytabInformation?>? keytabInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keytabInformation':
          ?pulumi.Input.mapOptionalInputValue<
            KeytabInformation,
            Map<String, dynamic>
          >(keytabInformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keytabInformation: pulumi.decodeOptionalObjectInput(
        map['keytabInformation'],
        KeytabInformation.fromMap,
      ),
    );
  }
}
