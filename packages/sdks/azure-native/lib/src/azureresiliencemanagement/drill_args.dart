import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'regional_drill_properties.dart';
import 'zonal_drill_properties.dart';

/// {@template pulumi_azureresiliencemanagement_drill_args_doc}
/// The set of arguments for Drill.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_drill_args_doc}
class const DrillArgs({
  /// The name of the Drill
  final pulumi.Input<String?>? drillName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DrillArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<DrillArgsPropertiesUnion?>(
          input,
          (value) =>
              value == null ? null : DrillArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drillName': ?drillName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'properties': ?properties,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drillName: pulumi.decodeOptionalInput(
        map['drillName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'drillType' wire property.
sealed class DrillArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DrillArgsPropertiesUnion item => item,
    RegionalDrillProperties item =>
      DrillArgsPropertiesUnionAsRegionalDrillProperties(item),
    ZonalDrillProperties item => DrillArgsPropertiesUnionAsZonalDrillProperties(
      item,
    ),
    Map map => pulumi.decodeObject(map, DrillArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid DrillArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['drillType']) {
    'Regional' => DrillArgsPropertiesUnionAsRegionalDrillProperties(
      RegionalDrillProperties.fromMap(map),
    ),
    'Zonal' => DrillArgsPropertiesUnionAsZonalDrillProperties(
      ZonalDrillProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DrillArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DrillArgsPropertiesUnionAsRegionalDrillProperties(
  final RegionalDrillProperties value,
) extends DrillArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'drillType': 'Regional', ...value.toMap()};
}

final class const DrillArgsPropertiesUnionAsZonalDrillProperties(
  final ZonalDrillProperties value,
) extends DrillArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'drillType': 'Zonal', ...value.toMap()};
}
