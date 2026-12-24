// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesHpt({
  /// Configures the maximum page size supported by the hypervisor for the HPT feature.
  final pulumi.Input<String?>? maxPageSize,

  /// Sets the unit for the maximum page size configured for the HPT feature.
  final pulumi.Input<String?>? maxPageSizeUnit,

  /// Controls whether the resizing of physical pages for the HPT feature is allowed.
  final pulumi.Input<String?>? resizing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxPageSize': ?maxPageSize,
      'maxPageSizeUnit': ?maxPageSizeUnit,
      'resizing': ?resizing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPageSize: pulumi.decodeOptionalInput(
        map['maxPageSize'],
        pulumi.decodeString,
      ),
      maxPageSizeUnit: pulumi.decodeOptionalInput(
        map['maxPageSizeUnit'],
        pulumi.decodeString,
      ),
      resizing: pulumi.decodeOptionalInput(
        map['resizing'],
        pulumi.decodeString,
      ),
    );
  }
}
