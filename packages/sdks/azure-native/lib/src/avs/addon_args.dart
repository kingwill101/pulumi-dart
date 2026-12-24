import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_arc_properties.dart';
import 'addon_hcx_properties.dart';
import 'addon_srm_properties.dart';
import 'addon_vr_properties.dart';

/// {@template pulumi_avs_addon_args_doc}
/// The set of arguments for Addon.
/// {@endtemplate}
/// {@macro pulumi_avs_addon_args_doc}
class const AddonArgs({
  /// Name of the addon.
  final pulumi.Input<String?>? addonName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<AddonArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<AddonArgsPropertiesUnion?>(
          input,
          (value) =>
              value == null ? null : AddonArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'privateCloudName': privateCloudName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptionalInput(
        map['addonName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'addonType' wire property.
sealed class AddonArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AddonArgsPropertiesUnion item => item,
    AddonArcProperties item => AddonArgsPropertiesUnionAsAddonArcProperties(
      item,
    ),
    AddonHcxProperties item => AddonArgsPropertiesUnionAsAddonHcxProperties(
      item,
    ),
    AddonSrmProperties item => AddonArgsPropertiesUnionAsAddonSrmProperties(
      item,
    ),
    AddonVrProperties item => AddonArgsPropertiesUnionAsAddonVrProperties(item),
    Map map => pulumi.decodeObject(map, AddonArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid AddonArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['addonType']) {
    'Arc' => AddonArgsPropertiesUnionAsAddonArcProperties(
      AddonArcProperties.fromMap(map),
    ),
    'HCX' => AddonArgsPropertiesUnionAsAddonHcxProperties(
      AddonHcxProperties.fromMap(map),
    ),
    'SRM' => AddonArgsPropertiesUnionAsAddonSrmProperties(
      AddonSrmProperties.fromMap(map),
    ),
    'VR' => AddonArgsPropertiesUnionAsAddonVrProperties(
      AddonVrProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AddonArgsPropertiesUnion discriminator',
    ),
  };
}

final class const AddonArgsPropertiesUnionAsAddonArcProperties(
  final AddonArcProperties value,
) extends AddonArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'Arc', ...value.toMap()};
}

final class const AddonArgsPropertiesUnionAsAddonHcxProperties(
  final AddonHcxProperties value,
) extends AddonArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'HCX', ...value.toMap()};
}

final class const AddonArgsPropertiesUnionAsAddonSrmProperties(
  final AddonSrmProperties value,
) extends AddonArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'SRM', ...value.toMap()};
}

final class const AddonArgsPropertiesUnionAsAddonVrProperties(
  final AddonVrProperties value,
) extends AddonArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'addonType': 'VR', ...value.toMap()};
}
