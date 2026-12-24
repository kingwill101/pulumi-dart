// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_app_version_resources_volume.dart';

class const FlexibleAppVersionResources({
  /// Number of CPU cores needed.
  final pulumi.Input<int?>? cpu,

  /// Disk size (GB) needed.
  final pulumi.Input<int?>? diskGb,

  /// Memory (GB) needed.
  final pulumi.Input<double?>? memoryGb,

  /// List of ports, or port pairs, to forward from the virtual machine to the application container.
  /// Structure is documented below.
  final pulumi.Input<List<FlexibleAppVersionResourcesVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'diskGb': ?diskGb,
      'memoryGb': ?memoryGb,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlexibleAppVersionResourcesVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  FlexibleAppVersionResourcesVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt),
      diskGb: pulumi.decodeOptionalInput(map['diskGb'], pulumi.decodeInt),
      memoryGb: pulumi.decodeOptionalInput(
        map['memoryGb'],
        pulumi.decodeNumber,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          FlexibleAppVersionResourcesVolume.fromMap,
        ),
      ),
    );
  }
}
