// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMemoryTune({
  /// Specifies the hard limit for memory allocation, influencing how much memory the domain can consume.
  final pulumi.Input<double?>? hardLimit,

  /// Defines the unit used for specifying the hard limit on memory allocation.
  final pulumi.Input<String?>? hardLimitUnit,

  /// Sets the minimum guaranteed memory allocation for the domain, ensuring it has sufficient resources.
  final pulumi.Input<double?>? minGuarantee,

  /// Specifies the unit for the minimum guaranteed memory allocation.
  final pulumi.Input<String?>? minGuaranteeUnit,

  /// Configures the soft limit for memory usage, allowing for temporary increases beyond this point, if necessary.
  final pulumi.Input<double?>? softLimit,

  /// Sets the unit for the specified soft limit on memory allocation.
  final pulumi.Input<String?>? softLimitUnit,

  /// Defines the hard limit for swap usage, controlling the maximum amount of swapped memory allowed.
  final pulumi.Input<double?>? swapHardLimit,

  /// Specifies the unit for the swap hard limit configuration.
  final pulumi.Input<String?>? swapHardLimitUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardLimit': ?hardLimit,
      'hardLimitUnit': ?hardLimitUnit,
      'minGuarantee': ?minGuarantee,
      'minGuaranteeUnit': ?minGuaranteeUnit,
      'softLimit': ?softLimit,
      'softLimitUnit': ?softLimitUnit,
      'swapHardLimit': ?swapHardLimit,
      'swapHardLimitUnit': ?swapHardLimitUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardLimit: pulumi.decodeOptionalInput(
        map['hardLimit'],
        pulumi.decodeNumber,
      ),
      hardLimitUnit: pulumi.decodeOptionalInput(
        map['hardLimitUnit'],
        pulumi.decodeString,
      ),
      minGuarantee: pulumi.decodeOptionalInput(
        map['minGuarantee'],
        pulumi.decodeNumber,
      ),
      minGuaranteeUnit: pulumi.decodeOptionalInput(
        map['minGuaranteeUnit'],
        pulumi.decodeString,
      ),
      softLimit: pulumi.decodeOptionalInput(
        map['softLimit'],
        pulumi.decodeNumber,
      ),
      softLimitUnit: pulumi.decodeOptionalInput(
        map['softLimitUnit'],
        pulumi.decodeString,
      ),
      swapHardLimit: pulumi.decodeOptionalInput(
        map['swapHardLimit'],
        pulumi.decodeNumber,
      ),
      swapHardLimitUnit: pulumi.decodeOptionalInput(
        map['swapHardLimitUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
