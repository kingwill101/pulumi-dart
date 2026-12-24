// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_directory_service_ldap.dart';

class const GetInstanceDirectoryService({
  /// Configuration for LDAP servers.
  required final pulumi.Input<List<GetInstanceDirectoryServiceLdap>> ldaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ldaps':
          pulumi.Input.mapInputValue<
            List<GetInstanceDirectoryServiceLdap>,
            List<Map<String, dynamic>>
          >(
            ldaps,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceDirectoryServiceLdap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ldaps: pulumi.decodeInput(
        map['ldaps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceDirectoryServiceLdap.fromMap,
        ),
      ),
    );
  }
}
