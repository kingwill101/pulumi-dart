// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPublicConfigurationsConfig({
  /// A description of the Public Maintenance Configuration.
  required final pulumi.Input<String> description,

  /// The duration of the Public Maintenance Configuration window.
  required final pulumi.Input<String> duration,

  /// The id of the Public Maintenance Configuration.
  required final pulumi.Input<String> id,

  /// The Azure location to filter the list of Public Maintenance Configurations against.
  required final pulumi.Input<String> location,

  /// The scope of the Public Maintenance Configuration.
  required final pulumi.Input<String> maintenanceScope,

  /// The name of the Public Maintenance Configuration.
  required final pulumi.Input<String> name,

  /// The recurring window to filter the list of Public Maintenance Configurations against. Possible values are `Monday-Thursday` and `Friday-Sunday`
  required final pulumi.Input<String> recurEvery,

  /// The time zone for the maintenance window.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'duration': duration,
      'id': id,
      'location': location,
      'maintenanceScope': maintenanceScope,
      'name': name,
      'recurEvery': recurEvery,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maintenanceScope: pulumi.decodeInput(
        map['maintenanceScope'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recurEvery: pulumi.decodeInput(map['recurEvery'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
