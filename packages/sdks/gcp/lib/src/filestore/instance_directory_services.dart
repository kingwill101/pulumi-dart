// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_directory_services_ldap.dart';

class const InstanceDirectoryServices({
  /// Configuration for LDAP servers.
  /// Structure is documented below.
  final pulumi.Input<InstanceDirectoryServicesLdap?>? ldap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ldap':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceDirectoryServicesLdap,
            Map<String, dynamic>
          >(ldap, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ldap: pulumi.decodeOptionalObjectInput(
        map['ldap'],
        InstanceDirectoryServicesLdap.fromMap,
      ),
    );
  }
}
