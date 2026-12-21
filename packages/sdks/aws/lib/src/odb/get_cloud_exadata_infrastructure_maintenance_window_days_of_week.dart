// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek {
  /// Name of the month.
  final pulumi.Input<String> name;

  /// Creates a new [GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek].
  /// [name] Name of the month.
  const GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek.fromMap(Map<String, dynamic> map) {
    return GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek(
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
