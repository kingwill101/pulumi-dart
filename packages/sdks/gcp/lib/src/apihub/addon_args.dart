// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_config.dart';

/// {@template pulumi_apihub_addon_addon_args_doc}
/// The set of arguments for Addon.
/// {@endtemplate}
/// {@macro pulumi_apihub_addon_addon_args_doc}
class const AddonArgs({
  /// The ID of the addon.
  required final pulumi.Input<String> addonId,

  /// The configuration of the addon.
  /// Structure is documented below.
  required final pulumi.Input<AddonConfig> config,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonId': addonId,
      'config': pulumi.Input.mapInputValue<AddonConfig, Map<String, dynamic>>(
        config,
        (value) => value.toMap(),
      ),
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonId: pulumi.decodeInput(map['addonId'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(map['config'], AddonConfig.fromMap),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
