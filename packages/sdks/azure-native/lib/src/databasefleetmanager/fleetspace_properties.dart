// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'main_principal.dart';

/// A Fleetspace properties.
class const FleetspaceProperties({
  /// Maximum number of vCores database fleet manager is allowed to provision in the fleetspace.
  final pulumi.Input<int?>? capacityMax,

  /// Main Microsoft Entra ID principal that has admin access to all databases in the fleetspace.
  final pulumi.Input<MainPrincipal?>? mainPrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityMax': ?capacityMax,
      'mainPrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            MainPrincipal,
            Map<String, dynamic>
          >(mainPrincipal, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityMax: pulumi.decodeOptionalInput(
        map['capacityMax'],
        pulumi.decodeInt,
      ),
      mainPrincipal: pulumi.decodeOptionalObjectInput(
        map['mainPrincipal'],
        MainPrincipal.fromMap,
      ),
    );
  }
}
