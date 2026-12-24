// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies operating system operation settings for cluster provisioning.
class const BareMetalAdminOsEnvironmentConfigResponse({
  /// Whether the package repo should be added when initializing bare metal machines.
  required final pulumi.Input<bool> packageRepoExcluded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'packageRepoExcluded': packageRepoExcluded};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      packageRepoExcluded: pulumi.decodeInput(
        map['packageRepoExcluded'],
        pulumi.decodeBool,
      ),
    );
  }
}
