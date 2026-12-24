// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LicenseResourceRequirementsComputeBeta({
  /// Minimum number of guest cpus required to use the Instance. Enforced at Instance creation and Instance start.
  final pulumi.Input<int?>? minGuestCpuCount,

  /// Minimum memory required to use the Instance. Enforced at Instance creation and Instance start.
  final pulumi.Input<int?>? minMemoryMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minGuestCpuCount': ?minGuestCpuCount,
      'minMemoryMb': ?minMemoryMb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minGuestCpuCount: pulumi.decodeOptionalInput(
        map['minGuestCpuCount'],
        pulumi.decodeInt,
      ),
      minMemoryMb: pulumi.decodeOptionalInput(
        map['minMemoryMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
