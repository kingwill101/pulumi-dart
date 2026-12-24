// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration that services will be excluded when creating cluster.
class const ExcludedServicesConfigResponse({
  /// The config id of excluded services.
  final pulumi.Input<String?>? excludedServicesConfigId,

  /// The list of excluded services.
  final pulumi.Input<String?>? excludedServicesList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedServicesConfigId': ?excludedServicesConfigId,
      'excludedServicesList': ?excludedServicesList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedServicesConfigId: pulumi.decodeOptionalInput(
        map['excludedServicesConfigId'],
        pulumi.decodeString,
      ),
      excludedServicesList: pulumi.decodeOptionalInput(
        map['excludedServicesList'],
        pulumi.decodeString,
      ),
    );
  }
}
