// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_resources_instance.dart';

/// NamedResourcesResources is used in ResourceModel.
class const NamedResourcesResources({
  /// The list of all individual resources instances currently available.
  required final pulumi.Input<List<NamedResourcesInstance>> instances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instances':
          pulumi.Input.mapInputValue<
            List<NamedResourcesInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  NamedResourcesInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instances: pulumi.decodeInput(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, NamedResourcesInstance.fromMap),
      ),
    );
  }
}
