// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_get_public_configurations_get_public_configurations_args_doc}
/// Arguments for getPublicConfigurations.
/// {@endtemplate}
/// {@macro pulumi_maintenance_get_public_configurations_get_public_configurations_args_doc}
class const GetPublicConfigurationsArgs({
  /// The Azure location to filter the list of Public Maintenance Configurations against.
  final pulumi.Input<String?>? location,

  /// The recurring window to filter the list of Public Maintenance Configurations against. Possible values are `Monday-Thursday` and `Friday-Sunday`
  final pulumi.Input<String?>? recurEvery,

  /// The scope to filter the list of Public Maintenance Configurations against. Possible values are `Extension`, `Host`, `InGuestPatch`, `OSImage`, `SQLDB` and `SQLManagedInstance`.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'recurEvery': ?recurEvery,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      recurEvery: pulumi.decodeOptionalInput(
        map['recurEvery'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
