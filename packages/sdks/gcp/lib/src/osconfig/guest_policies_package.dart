// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesPackage({
  /// The desiredState the agent should maintain for this package. The default is to ensure the package is installed.
  /// Possible values are: `INSTALLED`, `UPDATED`, `REMOVED`.
  final pulumi.Input<String?>? desiredState,

  /// Type of package manager that can be used to install this package. If a system does not have the package manager,
  /// the package is not installed or removed no error message is returned. By default, or if you specify ANY,
  /// the agent attempts to install and remove this package using the default package manager.
  /// This is useful when creating a policy that applies to different types of systems.
  /// The default behavior is ANY.
  /// Default value is `ANY`.
  /// Possible values are: `ANY`, `APT`, `YUM`, `ZYPPER`, `GOO`.
  final pulumi.Input<String?>? manager,

  /// The name of the package. A package is uniquely identified for conflict validation
  /// by checking the package name and the manager(s) that the package targets.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'desiredState': ?desiredState,
      'manager': ?manager,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      manager: pulumi.decodeOptionalInput(map['manager'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
