// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'license_containeranalysis_v1beta1.dart';
import 'location_containeranalysis_v1beta1.dart';

/// This represents how a particular software package may be installed on a system.
class const InstallationContaineranalysisV1beta1({
  /// Licenses that have been declared by the authors of the package.
  final pulumi.Input<LicenseContaineranalysisV1beta1?>? license,

  /// All of the places within the filesystem versions of this package have been found.
  final pulumi.Input<List<LocationContaineranalysisV1beta1>?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'license':
          ?pulumi.Input.mapOptionalInputValue<
            LicenseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(license, (value) => value.toMap()),
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocationContaineranalysisV1beta1>,
            List<Map<String, dynamic>>
          >(
            location,
            (value) =>
                pulumi.Input.encodeList<
                  LocationContaineranalysisV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        LicenseContaineranalysisV1beta1.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        (value) => pulumi.decodeObjectList(
          value,
          LocationContaineranalysisV1beta1.fromMap,
        ),
      ),
    );
  }
}
