// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_instance_patch.dart';

/// NamedResourcesResources is used in ResourceModel.
class const NamedResourcesResourcesPatch({
  /// The list of all individual resources instances currently available.
  final pulumi.Input<List<NamedResourcesInstancePatch>?>? instances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamedResourcesInstancePatch>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  NamedResourcesInstancePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, NamedResourcesInstancePatch.fromMap),
      ),
    );
  }
}
