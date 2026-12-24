// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_authentication_active_directory.dart';
import 'managed_cluster_authentication_certificate.dart';

class const ManagedClusterAuthentication({
  /// A `activeDirectory` block as defined above.
  final pulumi.Input<ManagedClusterAuthenticationActiveDirectory?>?
  activeDirectory,

  /// One or more `certificate` blocks as defined below.
  final pulumi.Input<List<ManagedClusterAuthenticationCertificate>?>?
  certificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAuthenticationActiveDirectory,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterAuthenticationCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterAuthenticationCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeOptionalObjectInput(
        map['activeDirectory'],
        ManagedClusterAuthenticationActiveDirectory.fromMap,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterAuthenticationCertificate.fromMap,
        ),
      ),
    );
  }
}
