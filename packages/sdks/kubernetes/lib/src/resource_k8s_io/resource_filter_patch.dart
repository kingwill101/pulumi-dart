// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_filter_patch.dart';

/// ResourceFilter is a filter for resources from one particular driver.
class const ResourceFilterPatch({
  /// DriverName is the name used by the DRA driver kubelet plugin.
  final pulumi.Input<String?>? driverName,

  /// NamedResources describes a resource filter using the named resources model.
  final pulumi.Input<NamedResourcesFilterPatch?>? namedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'driverName': ?driverName,
      'namedResources':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesFilterPatch,
            Map<String, dynamic>
          >(namedResources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverName: pulumi.decodeOptionalInput(
        map['driverName'],
        pulumi.decodeString,
      ),
      namedResources: pulumi.decodeOptionalObjectInput(
        map['namedResources'],
        NamedResourcesFilterPatch.fromMap,
      ),
    );
  }
}
