// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_resource_subresource_scale_patch.dart';

/// CustomResourceSubresources defines the status and scale subresources for CustomResources.
class const CustomResourceSubresourcesPatch({
  /// scale indicates the custom resource should serve a `/scale` subresource that returns an `autoscaling/v1` Scale object.
  final pulumi.Input<CustomResourceSubresourceScalePatch?>? scale,

  /// status indicates the custom resource should serve a `/status` subresource. When enabled: 1. requests to the custom resource primary endpoint ignore changes to the `status` stanza of the object. 2. requests to the custom resource `/status` subresource ignore changes to anything other than the `status` stanza of the object.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            CustomResourceSubresourceScalePatch,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        CustomResourceSubresourceScalePatch.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
