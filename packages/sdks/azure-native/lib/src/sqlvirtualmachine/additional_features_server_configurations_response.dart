// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional SQL Server feature settings.
class const AdditionalFeaturesServerConfigurationsResponse({
  /// Enable or disable R services (SQL 2016 onwards).
  final pulumi.Input<bool?>? isRServicesEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isRServicesEnabled': ?isRServicesEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isRServicesEnabled: pulumi.decodeOptionalInput(
        map['isRServicesEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
